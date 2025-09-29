module example::unused {
    /// trivial function with an intentionally unused variable to trigger a lint warning
    public fun hello(): u64 {
        let unused: u64 = 0u64; // expect: unused variable warning
        42u64
    }
}
