def merge_sort(array)
  if array.length <= 1
    return array
  else
    array_left = merge_sort(array.slice!(0, array.length/2))
    array_right = merge_sort(array)
  end

  array = []

  while array_left.length > 0 && array_right.length > 0
    if array_left[0] < array_right[0]
      array.push(array_left.slice!(0))
    else
      array.push(array_right.slice!(0))
    end
  end

  if array_left.empty?
    array += array_right
  elsif array_right.empty?
    array += array_left
  end

  return array
end

p merge_sort([9, 8, 7, 6, 5, 4, 3, 2, 1])