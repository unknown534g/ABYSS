from __future__ import annotations

import re
import unittest
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
V2 = ROOT / "implementation" / "v2"
SRC = V2 / "src"


def read(relative_path: str) -> str:
    return (ROOT / relative_path).read_text(encoding="utf-8")


class ConfigurationTests(unittest.TestCase):
    def test_prototype_uses_isolated_datastore(self) -> None:
        config = read("implementation/v2/src/shared/Config.lua")
        self.assertRegex(config, r'DataStoreName\s*=\s*"[^"]*_TEST_[^"]*"')

    def test_session_timeout_exceeds_multiple_autosaves(self) -> None:
        config = read("implementation/v2/src/shared/Config.lua")
        autosave = int(re.search(r"AutosaveInterval\s*=\s*(\d+)", config).group(1))
        timeout = int(re.search(r"SessionLockTimeout\s*=\s*(\d+)", config).group(1))
        self.assertGreaterEqual(timeout, autosave * 3)
        margin = int(re.search(r"SessionLockSafetyMargin\s*=\s*(\d+)", config).group(1))
        self.assertGreater(margin, 0)
        self.assertLess(margin, timeout)

    def test_profile_limits_are_positive(self) -> None:
        config = read("implementation/v2/src/shared/Config.lua")
        for field in ("MaxCreatures", "MaxCoins", "MaxUpgradeLevel"):
            match = re.search(rf"{field}\s*=\s*(\d+)", config)
            self.assertIsNotNone(match, field)
            self.assertGreater(int(match.group(1)), 0, field)


class CreatureCatalogTests(unittest.TestCase):
    def test_catalog_entries_are_consistent_and_balanced(self) -> None:
        source = read("implementation/v2/src/shared/CreatureCatalog.lua")
        entries = re.findall(
            r"^ {4}([a-z0-9_]+)\s*=\s*\{(.*?)^ {4}\},",
            source,
            flags=re.MULTILINE | re.DOTALL,
        )
        self.assertGreaterEqual(len(entries), 4, "Expected at least four starter creatures.")
        ids: set[str] = set()

        for key, body in entries:
            self.assertNotIn(key, ids, f"Duplicate creature key: {key}")
            ids.add(key)
            self.assertRegex(body, rf'Id\s*=\s*"{re.escape(key)}"')
            self.assertRegex(body, r'Name\s*=\s*"[^"]+"')
            self.assertRegex(body, r'Zone\s*=\s*"The Shallows"')
            self.assertRegex(body, r'Rarity\s*=\s*"(Common|Uncommon|Rare|Epic|Legendary|Mythic)"')

            chance = re.search(r"CatchChance\s*=\s*([0-9.]+)", body)
            coins = re.search(r"Coins\s*=\s*(\d+)", body)
            self.assertIsNotNone(chance, key)
            self.assertIsNotNone(coins, key)
            self.assertGreater(float(chance.group(1)), 0.0, key)
            self.assertLessEqual(float(chance.group(1)), 1.0, key)
            self.assertGreaterEqual(int(coins.group(1)), 0, key)

        self.assertIn("table.freeze(definition)", source)
        self.assertIn("return table.freeze(definitions)", source)


class PersistenceSafetyTests(unittest.TestCase):
    def test_load_and_save_use_atomic_update_and_session_ownership(self) -> None:
        source = read("implementation/v2/src/server/DataService.lua")
        self.assertGreaterEqual(source.count("store:UpdateAsync"), 2)
        self.assertIn("SessionLockTimeout", source)
        self.assertIn("existing.SessionLock.Token ~= token", source)
        self.assertIn("profileOwners[userId] == player", source)
        self.assertIn("profileOwners[userId] ~= player", source)
        self.assertIn("function DataService:IsClosing", source)
        self.assertIn("existing.SessionLock.LastHeartbeat = os.time()", source)
        self.assertIn("confirmedHeartbeatAt = result.SessionLock.LastHeartbeat", source)
        self.assertNotIn("store:GetAsync", source)

    def test_future_schema_fails_closed_and_bad_values_are_sanitized(self) -> None:
        source = read("implementation/v2/src/server/DataService.lua")
        self.assertIn("raw.SchemaVersion > Config.DataSchemaVersion", source)
        self.assertIn("isFiniteNumber(raw.Coins)", source)
        self.assertIn("CreatureCatalog[record.CreatureId] ~= nil", source)
        self.assertIn("seenUids[uid]", source)
        self.assertIn("math.clamp", source)
        self.assertIn("Stored player data is not a table.", source)
        self.assertIn("Stored profile envelope has invalid or missing Data.", source)
        self.assertIn("Stored profile envelope has invalid session metadata.", source)

    def test_lease_expiry_blocks_rewards_and_is_detected(self) -> None:
        source = read("implementation/v2/src/server/DataService.lua")
        self.assertIn("function DataService:HasLostSession", source)
        self.assertIn("SessionLockTimeout - Config.Saving.SessionLockSafetyMargin", source)
        self.assertIn('Your data session expired. Please rejoin.', source)
        self.assertIn("sessionLost[userId] = true", source)

    def test_final_release_closes_profile_before_saving(self) -> None:
        source = read("implementation/v2/src/server/DataService.lua")
        self.assertIn("profileClosing[userId] = true", source)
        self.assertIn("if profileClosing[userId] then", source)
        self.assertIn("existing.SessionLock = nil", source)
        self.assertIn("if saved and release then", source)
        self.assertIn("local activeLoader = loading[userId]", read("implementation/v2/src/server/Main.server.lua"))
        self.assertIn("local loading: {[number]: Player}", read("implementation/v2/src/server/Main.server.lua"))

    def test_final_release_has_bounded_retries(self) -> None:
        source = read("implementation/v2/src/server/DataService.lua")
        self.assertIn("Config.Saving.ReleaseRetryCount", source)
        self.assertIn("Config.Saving.ReleaseRetryDelay * attempt", source)
        self.assertIn("retain the local profile", source)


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


class ProductContractTests(unittest.TestCase):
    def test_v2_source_contains_no_player_swimming_or_oxygen_system(self) -> None:
        for path in SRC.rglob("*.lua"):
            source = path.read_text(encoding="utf-8").lower()
            for forbidden in ("oxygen meter", "swimming controls", "player swim", "dive timer"):
                self.assertNotIn(forbidden, source, f"{forbidden!r} found in {path}")


if __name__ == "__main__":
    unittest.main(verbosity=2)
