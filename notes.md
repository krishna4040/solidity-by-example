# Variable Declaration
```code
<type> <visibility> <modifiers> <variableName> = <initialValue>;
```

# Function Declaration
```code
function functionName(<parameters>)
    <visibility>
    <stateMutability>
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

