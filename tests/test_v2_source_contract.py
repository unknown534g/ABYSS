from __future__ import annotations

import json
import re
import unittest
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
SRC = ROOT / "implementation" / "v2" / "src"
VENDOR = ROOT / "implementation" / "v2" / "vendor"


def read(relative_path: str) -> str:
    return (ROOT / relative_path).read_text(encoding="utf-8")



class RojoProjectSafetyTests(unittest.TestCase):
    def test_rojo_mapping_is_bound_to_the_abss_place(self) -> None:
        project = json.loads(read("default.project.json"))
        self.assertEqual(project["placeId"], 133167205383260)
        self.assertEqual(project["gameId"], 10790568813)
        self.assertEqual(project["servePlaceIds"], [133167205383260])

    def test_all_mapped_containers_preserve_unmapped_studio_instances(self) -> None:
        project = json.loads(read("default.project.json"))
        visited: list[dict] = []

        def walk(node: dict) -> None:
            if "$className" in node:
                visited.append(node)
                self.assertIs(
                    node.get("$ignoreUnknownInstances"),
                    True,
                    "Every mapped container must preserve unknown Studio instances.",
                )
            for key, value in node.items():
                if not key.startswith("$") and isinstance(value, dict):
                    walk(value)

        walk(project["tree"])
        self.assertGreater(len(visited), 0)

    def test_rojo_project_maps_only_isolated_v2_scripts(self) -> None:
        project = json.loads(read("default.project.json"))
        encoded = json.dumps(project)
        for forbidden in ('"Workspace"', '"Lighting"', '"Terrain"', '"StarterGui"'):
            self.assertNotIn(forbidden, encoded)

        for required in (
            "implementation/v2/src/shared/Config.lua",
            "implementation/v2/src/shared/CreatureCatalog.lua",
            "implementation/v2/src/server/DataService.lua",
            "implementation/v2/src/server/CaptureService.lua",
            "implementation/v2/src/server/Main.server.lua",
            "implementation/v2/src/client/Main.client.lua",
            "implementation/v2/vendor/ProfileStore.luau",
        ):
            self.assertIn(required, encoded)

    def test_rojo_bootstraps_are_disabled_until_studio_validation(self) -> None:
        project = json.loads(read("default.project.json"))
        server_main = project["tree"]["ServerScriptService"]["ABYSS_V2"]["Main"]
        client_main = (
            project["tree"]["StarterPlayer"]["StarterPlayerScripts"]["ABYSS_V2"]["Main"]
        )
        self.assertIs(server_main["$properties"]["Disabled"], True)
        self.assertIs(client_main["$properties"]["Disabled"], True)


class ConfigurationTests(unittest.TestCase):
    def test_persistence_uses_an_isolated_profile_store_namespace(self) -> None:
        config = read("implementation/v2/src/shared/Config.lua")
        match = re.search(r'DataStoreName\s*=\s*"([^"]+)"', config)
        self.assertIsNotNone(match)
        store_name = match.group(1)
        self.assertIn("PROFILESTORE_TEST", store_name)
        self.assertLessEqual(len(store_name), 50)

    def test_live_datastore_is_denied_by_default_and_allowlisted_to_a_test_place(self) -> None:
        config = read("implementation/v2/src/shared/Config.lua")
        self.assertIn("AllowLiveDataStore = false", config)
        self.assertIn("LiveDataStorePlaceId = 0", config)
        self.assertIn("ProductionPlaceId = 133167205383260", config)
        autosave = int(re.search(r"AutosaveInterval\s*=\s*(\d+)", config).group(1))
        self.assertGreaterEqual(autosave, 60)

    def test_profile_limits_are_positive(self) -> None:
        config = read("implementation/v2/src/shared/Config.lua")
        for field in ("MaxCreatures", "MaxCoins", "MaxUpgradeLevel"):
            match = re.search(rf"{field}\s*=\s*(\d+)", config)
            self.assertIsNotNone(match, field)
            self.assertGreater(int(match.group(1)), 0, field)


class CreatureCatalogTests(unittest.TestCase):
    def test_catalog_has_four_valid_unique_creatures_per_zone(self) -> None:
        source = read("implementation/v2/src/shared/CreatureCatalog.lua")
        roster = read("CREATURE_ROSTER.md")
        entries = re.findall(
            r"^ {4}([a-z0-9_]+)\\s*=\\s*\\{(.*?)^ {4}\\},",
            source,
            flags=re.MULTILINE | re.DOTALL,
        )
        expected_zones = {
            "The Shallows",
            "Coral Gardens",
            "Kelp Forest",
            "Sunken Ruins",
            "The Deep",
            "Abyssal Trench",
        }
        self.assertEqual(len(entries), 24, "Expected the complete 24-creature catalog.")
        ids: set[str] = set()
        counts = {zone: 0 for zone in expected_zones}

        for key, body in entries:
            self.assertNotIn(key, ids, f"Duplicate creature key: {key}")
            ids.add(key)
            self.assertIn(f"`{key}`", roster)
            self.assertRegex(body, rf'Id\\s*=\\s*"{re.escape(key)}"')
            self.assertRegex(body, r'Name\\s*=\\s*"[^"]+"')
            zone = re.search(r'Zone\\s*=\\s*"([^"]+)"', body)
            rarity = re.search(
                r'Rarity\\s*=\\s*"(Common|Uncommon|Rare|Epic|Legendary|Mythic)"',
                body,
            )
            chance = re.search(r"CatchChance\\s*=\\s*([0-9.]+)", body)
            coins = re.search(r"Coins\\s*=\\s*(\\d+)", body)
            spawn_weight = re.search(r"SpawnWeight\\s*=\\s*([0-9.]+)", body)
            self.assertIsNotNone(zone, key)
            self.assertIsNotNone(rarity, key)
            self.assertIsNotNone(chance, key)
            self.assertIsNotNone(coins, key)
            self.assertIsNotNone(spawn_weight, key)
            self.assertIn(zone.group(1), expected_zones, key)
            counts[zone.group(1)] += 1
            self.assertGreater(float(chance.group(1)), 0.0, key)
            self.assertLess(float(chance.group(1)), 1.0, key)
            self.assertGreaterEqual(int(coins.group(1)), 0, key)
            self.assertGreater(float(spawn_weight.group(1)), 0.0, key)

        self.assertEqual(counts, {zone: 4 for zone in expected_zones})
        self.assertIn("table.freeze(definition)", source)
        self.assertIn("return table.freeze(definitions)", source)


class PersistenceSafetyTests(unittest.TestCase):
    def test_adapter_uses_profile_store_session_api(self) -> None:
        source = read("implementation/v2/src/server/DataService.lua")
        self.assertIn('ProfileStore.New(Config.DataStoreName, profileTemplate)', source)
        self.assertIn("ProfileStore.SetConstant", source)
        self.assertIn("StartSessionAsync", source)
        self.assertIn('local loaded, profileOrError = pcall(function()', source)
        self.assertIn("Profile session load threw", source)
        self.assertIn("Cancel = function()", source)
        self.assertIn("profile:AddUserId(userId)", source)
        self.assertIn("profile.OnSessionEnd:Connect", source)
        self.assertIn("profile:EndSession()", source)
        self.assertIn("profile:IsActive()", source)
        self.assertNotIn("DataStoreService", source)
        self.assertNotIn("UpdateAsync", source)

    def test_pinned_dependency_contains_lock_retry_and_shutdown_logic(self) -> None:
        source = (VENDOR / "ProfileStore.luau").read_text(encoding="utf-8")
        self.assertIn("ActiveSession", source)
        self.assertIn("SessionLoadCount", source)
        self.assertIn("repeat_save_flag", source)
        self.assertIn("game:BindToClose", source)
        self.assertIn("AUTO_SAVE_PERIOD", source)

    def test_profile_data_is_sanitized_and_schema_fails_closed(self) -> None:
        source = read("implementation/v2/src/server/DataService.lua")
        self.assertIn("function DataService:Load", source)
        self.assertIn("validateSchema(profile.Data)", source)
        self.assertIn("function DataService:Load", source)
        self.assertIn("validateSchema(profile.Data)", source)
        self.assertIn("version > Config.DataSchemaVersion", source)
        self.assertIn("isFiniteNumber(raw.Coins)", source)
        self.assertIn("CreatureCatalog[creatureId] ~= nil", source)
        self.assertIn("recordData.Uid", source)
        self.assertIn("recordData.CapturedAt", source)
        self.assertIn("seenUids[uid]", source)
        self.assertIn("Config.Profile.MaxCreatures", source)
        self.assertIn("Config.Profile.MaxCoins", source)
        self.assertIn("Config.Profile.MaxUpgradeLevel", source)

    def test_profile_closing_prevents_additional_rewards(self) -> None:
        source = read("implementation/v2/src/server/DataService.lua")
        grant_start = source.index("function DataService:GrantCapture")
        grant_end = source.index("\nfunction DataService:IsLoaded", grant_start)
        grant = source[grant_start:grant_end]
        self.assertIn("ProfileStore.IsClosing", grant)
        self.assertIn("profileClosing[userId]", grant)
        self.assertIn("profile:IsActive()", grant)
        self.assertIn("function DataService:Release", source)

    def test_final_release_closes_profile_before_ending_session(self) -> None:
        source = read("implementation/v2/src/server/DataService.lua")
        release_start = source.index("function DataService:Release")
        release = source[release_start:]
        self.assertLess(release.index("profileClosing[userId] = true"), release.index("profile:EndSession()"))
        self.assertLess(release.index("profile:EndSession()"), release.index("profiles[userId] = nil"))
        main = read("implementation/v2/src/server/Main.server.lua")
        self.assertIn("local activeLoader = loading[userId]", main)
        self.assertIn("local loading: {[number]: Player}", main)
        self.assertIn("Players.PlayerRemoving:Connect", main)

    def test_profile_store_is_mocked_unless_an_exact_nonproduction_test_place_is_allowlisted(self) -> None:
        source = read("implementation/v2/src/server/DataService.lua")
        self.assertIn("local persistence = Config.Persistence", source)
        self.assertIn("persistence.AllowLiveDataStore == true", source)
        self.assertIn("game.PlaceId ~= persistence.LiveDataStorePlaceId", source)
        self.assertIn("game.PlaceId == Config.ProductionPlaceId", source)
        self.assertIn('string.find(Config.DataStoreName, "TEST", 1, true)', source)
        self.assertIn("playerStore = playerStore.Mock", source)
        self.assertNotIn("RunService:IsStudio()", source)

    def test_store_namespace_and_dependency_are_documented(self) -> None:
        readme = read("implementation/v2/README.md")
        vendor_readme = (VENDOR / "README.md").read_text(encoding="utf-8")
        self.assertIn("ABYSS_V2_PROFILESTORE_TEST_PlayerData", readme)
        self.assertIn("45c9847cbcf1fc260369c50eb335aba7c35aecdd", vendor_readme)
        self.assertTrue((VENDOR / "ProfileStore.LICENSE").exists())


class CaptureSecurityTests(unittest.TestCase):
    def test_server_checks_tag_range_los_character_and_cooldown(self) -> None:
        source = read("implementation/v2/src/server/CaptureService.lua")
        for required in (
            "CollectionService:HasTag(model, TAG_NAME)",
            "Config.Capture.PlayerCooldown",
            "Config.Capture.MaxDistance + 2",
            "hasLineOfSight(character, model",
            "humanoid.Health <= 0",
            "dataService:GrantCapture(player, creatureId, definition.Coins)",
        ):
            self.assertIn(required, source)

    def test_tag_removal_disconnects_capture_prompt(self) -> None:
        source = read("implementation/v2/src/server/CaptureService.lua")
        self.assertIn("GetInstanceRemovedSignal(TAG_NAME)", source)
        self.assertIn("connection:Disconnect()", source)
        self.assertIn("generatedPrompt:Destroy()", source)
        self.assertIn("model.Destroying:Connect", source)

    def test_client_cannot_write_player_economy(self) -> None:
        client = read("implementation/v2/src/client/Main.client.lua")
        self.assertNotIn("GrantCapture", client)
        self.assertNotIn("DataStoreService", client)
        self.assertNotIn("OnServerEvent", client)
        self.assertNotIn("ServerScriptService", client)

    def test_server_ignores_snapshot_requests_until_profile_is_ready(self) -> None:
        source = read("implementation/v2/src/server/Main.server.lua")
        self.assertIn("not DataService:IsLoaded(player)", source)
        self.assertIn("or DataService:IsClosing(player)", source)
        self.assertIn("or DataService:HasLostSession(player)", source)


class CreatureSpawnTests(unittest.TestCase):
    def test_spawn_service_uses_server_templates_and_weighted_zone_pools(self) -> None:
        source = read("implementation/v2/src/server/CreatureSpawnService.lua")
        for required in (
            "ServerStorage",
            "Config.Spawn.PointTag",
            "Config.Capture.CreatureTag",
            "Config.Spawn.TemplateFolderName",
            "definition.SpawnWeight",
            "chooseCreature(slot.Zone)",
            "entry.Template:Clone()",
            'clone:SetAttribute("CreatureId"',
            'clone:SetAttribute("Zone"',
            "CollectionService:AddTag(clone, CREATURE_TAG)",
        ):
            self.assertIn(required, source)

    def test_each_spawn_point_has_one_active_creature_and_respawn_is_cancelable(self) -> None:
        source = read("implementation/v2/src/server/CreatureSpawnService.lua")
        self.assertIn("slotsByPoint[instance] then", source)
        self.assertIn("slot.ActiveModel ~= nil", source)
        self.assertIn("slot.RespawnToken += 1", source)
        self.assertIn("slot.RespawnToken == token", source)
        self.assertIn("GetInstanceRemovedSignal(SPAWN_TAG)", source)

    def test_successful_capture_consumes_the_creature_for_a_fresh_respawn(self) -> None:
        capture = read("implementation/v2/src/server/CaptureService.lua")
        self.assertIn("model:Destroy()", capture)
        self.assertNotIn("CreatureRespawnDelay", capture)
        main = read("implementation/v2/src/server/Main.server.lua")
        self.assertIn('require(services:WaitForChild("CreatureSpawnService"))', main)
        self.assertIn("CreatureSpawnService:Start()", main)

    def test_spawn_service_is_in_the_isolated_rojo_mapping(self) -> None:
        project = json.loads(read("default.project.json"))
        services = project["tree"]["ServerScriptService"]["ABYSS_V2"]["Services"]
        self.assertEqual(
            services["CreatureSpawnService"]["$path"],
            "implementation/v2/src/server/CreatureSpawnService.lua",
        )


class ProductContractTests(unittest.TestCase):
    def test_v2_source_contains_no_player_swimming_or_oxygen_system(self) -> None:
        for path in SRC.rglob("*.lua"):
            source = path.read_text(encoding="utf-8").lower()
            for forbidden in ("oxygen meter", "swimming controls", "player swim", "dive timer"):
                self.assertNotIn(forbidden, source, f"{forbidden!r} found in {path}")


if __name__ == "__main__":
    unittest.main(verbosity=2)
