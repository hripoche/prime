#!/usr/bin/env julia

function eratosthenes(n)
    primes = fill(true,n)
    primes[1] = false
    for p = 2:n
        primes[p] || continue
        for i = 2:div(n,p)
            primes[p*i] = false
        end
    end
    find(primes)
end

function get_primes(n::Int64)
  numbers = fill(true,n)
  numbers[1] = false

  for i = 2:isqrt(n)
    if numbers[i]
      for j = i:div(n,i)
        numbers[i*j] = false
      end
    end
  end

  primes = find(numbers) # t=3-5us
  return primes
end

@time primes = get_primes(10000)
println(get_primes(100))

function sigma(f,range)
    sum = 0
    for i in range
        sum += f(i)
    end
    sum
end

function pi(f,range)
    result = 1
    for i in range
        result *= f(i)
    end
    result

function euler_constant(n)
    sigma(x->1/x,1:n) - log(n)
end
