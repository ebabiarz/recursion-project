def fibs(num)
  i = num
  num_one = 0
  num_two = 1
  array = [num_one, num_two]

  until i == 2
    array.push(num_one + num_two)
    num_one = num_two
    num_two = array.last
    i -= 1
  end

  return array
end

def fibs_rec(num, array = [])
  puts "This was printed recursively"
  if num == 0
    return array
  elsif array.length < 2
    array.push(0, 1)
    fibs_rec(num - 2, array)
  else
    array.push(array[-1] + array[-2])
    fibs_rec(num - 1, array)
  end
end

p fibs_rec(14)

p fibs(14)