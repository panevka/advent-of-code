defmodule Day1 do

  @cycle_range 99 + 1

  def dial_left(current_number, rotation_count) do
    number = current_number - rotation_count

    spin_cycles_count = trunc(rotation_count / @cycle_range)


    partial = rem(rotation_count, @cycle_range)

    partial_crosses_zero? = current_number - partial < 0
    zero_passes =
      spin_cycles_count +
      (if partial_crosses_zero? do 1 else 0 end)

    new_number = if number < 0 do
      wanted_overflow = abs(rem(number, @cycle_range))
      @cycle_range - wanted_overflow
    else
      number
    end

    {new_number, zero_passes}
  end

  def dial_right(current_number, rotation_count) do
    number = current_number + rotation_count

    spin_cycles_count = div(rotation_count, @cycle_range)

    new_number = if number >= @cycle_range do
      rem(number, @cycle_range)
    else
      number
    end

    partial = rem(rotation_count, @cycle_range)

    partial_crosses_zero? = current_number + partial >= 100
    zero_passes =
      spin_cycles_count +
      (if partial_crosses_zero? do 1 else 0 end)

    {new_number, zero_passes}
  end

  def run do
      result =
        File.stream!("input.txt")
        |> Stream.map(&String.trim/1)
        |> Enum.reduce({50, 0}, fn line, {current_number, zero_count} ->

          direction = String.at(line, 0) # L or R
          rotation_count = String.slice(line, 1..-1//1) |> String.to_integer()

          result =
            case direction do
              "L" -> dial_left(current_number, rotation_count)
              "R" -> dial_right(current_number, rotation_count)
            end

          new_number = elem(result, 0)
          missed_zeros = elem(result, 1)

          total_zeros = missed_zeros

          IO.puts("#{direction}#{rotation_count} - from #{current_number} to #{new_number} by #{rotation_count}")
          IO.puts("total zeros: #{total_zeros}")

          IO.puts("missed_zeros: #{missed_zeros} | zero_locked_in #{new_number == 0}")

          new_zero_count = zero_count + total_zeros

          {new_number, new_zero_count}
        end)

      IO.puts("Total times dial landed on 0: #{elem(result, 1)}")
    end
end

Day1.run()
