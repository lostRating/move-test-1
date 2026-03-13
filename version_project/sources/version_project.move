module version_project::version_project {
    use sui::event;

    public struct VersionEvent has copy, drop {
        version: u64
    }

    public fun version(): u64 {
        let current_version = 2;
        event::emit(VersionEvent { version: current_version });
        current_version
    }
}
