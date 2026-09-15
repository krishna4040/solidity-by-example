# State Variable Declaration - Contract level
```code
<type> <visibility> <modifiers> <variableName> = <initialValue>;
```

# Local Variable Declaration - Function level
local variables only execute during function execution, so they cannot have visibility and modifiers

```code
<type> <data_location> <variable_name> = <initialValue>;
```

# Function Declaration
```code
function functionName(<parameters>)
    <visibility>
    <stateMutability>
    <inheritence>
    <modifiers>
    returns (<returnTypes>)
{
    // function body
}
```

## Visibility

| Keyword    | Who can call        |
| ---------- | ------------------- |
| `public`   | Anyone + internally |
| `private`  | Only this contract  |
| `internal` | Contract + child    |
| `external` | Only outside calls  |

## State Mutability

| Keyword   | Rule             |
| --------- | ---------------- |
| `view`    | Reads state only |
| `pure`    | Reads nothing    |
| `payable` | Can receive ETH  |
| *(none)*  | Can modify state |

## variable modifiers

| Keyword   | Rule             |
| --------- | ---------------- |
| `constant` | compile time  |
| `immutable`  | construtor time |

## Memory location
| Keyword  | Rule                |
| -------- | ------------------- |
| storage  | state variable      |
| memory   | variable in memeory |
| calldata | for function args   |

