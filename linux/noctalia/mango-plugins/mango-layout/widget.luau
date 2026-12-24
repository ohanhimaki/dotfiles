-- Match the Mango shortcuts, including Fair on Super+G.
local letters = { DW = "T", F = "G", G = "G", S = "S", M = "M" }

barWidget.setGlyph("")
noctalia.runStream("exec mmsg watch all-monitors", function(line)
    local ok, data = pcall(noctalia.json.decode, line)
    if not ok or not data or not data.monitors then return end
    for _, monitor in ipairs(data.monitors) do
        if monitor.active then
            barWidget.setText(letters[monitor.layout_symbol] or monitor.layout_symbol or "")
            return
        end
    end
    barWidget.setText("")
end)
