function trigger_cell(row, col, flags)
	local input = sc.lgetstr(row, col)

	-- Only run if the cell contains a non-empty string
	if not input or input == "" then
		return
	end

	local prefix = string.lower(input)

	-- Scan upward from the row right above the current cell to row 0
	for r = row - 1, 0, -1 do
		local candidate = sc.lgetstr(r, col)

		if candidate and candidate ~= "" then
			-- Check if the candidate starts with your typed prefix (case-insensitive)
			if string.sub(string.lower(candidate), 1, #prefix) == prefix and candidate ~= input then
				sc.lsetstr(row, col, candidate)
				return
			end
		end
	end
end
