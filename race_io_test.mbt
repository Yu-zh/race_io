// Blackbox tests run against the package's public API. Use `@race_io` to import.
// Prefer high-level behaviors over implementation details.
// Run `moon test` to execute and `moon test --update` to refresh snapshots.

///|
async fn ensure_dir(path : String) -> Unit {
  let _ = @fs.mkdir(path, permission=0o755) catch { _ => () }
}

///|
async fn wasm_tools_available() -> Bool {
  let base_dir = "target/wat_tests"
  ensure_dir(base_dir)
  let ok_path = base_dir + "/.wasm_tools_ok"
  let missing_path = base_dir + "/.wasm_tools_missing"
  if @fs.exists(ok_path) {
    return true
  }
  if @fs.exists(missing_path) {
    return false
  }
  let exit_code = @process.run("wasm-tools", ["--version"]) catch {
    _ => {
      let missing_file = @fs.create(missing_path, permission=0o644)
      missing_file.close()
      return false
    }
  }
  if exit_code == 0 {
    let ok_file = @fs.create(ok_path, permission=0o644)
    ok_file.close()
    return true
  }
  let missing_file = @fs.create(missing_path, permission=0o644)
  missing_file.close()
  false
}

///|
async test "t1_001" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_002" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_003" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_004" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_005" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_006" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_007" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_008" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_009" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_010" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_011" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_012" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_013" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_014" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_015" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_016" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_017" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_018" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_019" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_020" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_021" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_022" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_023" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_024" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_025" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_026" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_027" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_028" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_029" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_030" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_031" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_032" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_033" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_034" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_035" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_036" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_037" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_038" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_039" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_040" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_041" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_042" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_043" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_044" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_045" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_046" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_047" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_048" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_049" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_050" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_051" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_052" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_053" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_054" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_055" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_056" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_057" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_058" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_059" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_060" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_061" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_062" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_063" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_064" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_065" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_066" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_067" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_068" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_069" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_070" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_071" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_072" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_073" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_074" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_075" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_076" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_077" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_078" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_079" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_080" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_081" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_082" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_083" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_084" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_085" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_086" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_087" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_088" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_089" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_090" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_091" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_092" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_093" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_094" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_095" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_096" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_097" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_098" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_099" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_100" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_101" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_102" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_103" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_104" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_105" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_106" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_107" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_108" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_109" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_110" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_111" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_112" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_113" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_114" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_115" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_116" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_117" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_118" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_119" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_120" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_121" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_122" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_123" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_124" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_125" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_126" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_127" {
  wasm_tools_available() |> ignore
}

///|
async test "t1_128" {
  wasm_tools_available() |> ignore
}
