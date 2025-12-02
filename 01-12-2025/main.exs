# door, password, safe
# dial, numbers 0 - 99
# document containing sequence of rotations:
# either l(eft) - towards lower numbers
# or
# r(ight) - towards higher numbers
# each rotation has a distance - value, how many clicks (numbers) away you should rotate
# overflow - dial turned from 99 by r1 - makes selected number 0
# overflow - dial turned from 0 by l1 - makes selected number 99
# dial starts at number 50
# the actual password is the number of times the dial is left pointing at 0 after any rotation in the sequence

# current_number = 50
# zero_count = 0

dial_right = fn current_number, spins_number ->
  reduced_spins_number = spins_number

  number_after_spin =
    if reduced_spins_number + current_number > 99 do
      rem(current_number + reduced_spins_number, 100)
    else
      current_number + reduced_spins_number
    end
end

dial_left = fn current_number, spins_number ->
  reduced_spins_number = if spins_number > 99 do
        rem(spins_number, 100)
    else
        spins_number
    end

  number_after_spin =
    if current_number - reduced_spins_number < 0 do

      some_num = abs(current_number - reduced_spins_number)

      another_num = if some_num > 100 do
        100 - rem(some_num, 100)
      else
        100 - some_num
      end

    else
      current_number - reduced_spins_number
    end
end

handle_line = fn (line) ->
  code = Kernel.to_string(line)
  direction = String.at(code, 1)
  count_string = String.slice(code, 1..-1//1)
  count = String.to_integer(count_string)
  current_number = 50

  if code == "l" do
    dial_left.(current_number, count) == 0
  end

  if code == "r" do
    dial_right.(current_number, count) == 0
  end

end

result =
  File.stream!("input.txt")
  |> Stream.map(&String.trim/1)
  |> Enum.reduce({50, 0}, fn line, {current_number, zero_count} ->

    direction = String.at(line, 0)

    count = String.slice(line, 1..-1//1) |> String.to_integer()

    new_number =
      case direction do
        "L" -> dial_left.(current_number, count)
        "R" -> dial_right.(current_number, count)
      end

    new_zero_count =
      if new_number == 0 do
        zero_count + 1
      else
        zero_count
      end

    {new_number, new_zero_count}
  end)

IO.puts("Total times dial landed on 0: #{elem(result, 1)}")
