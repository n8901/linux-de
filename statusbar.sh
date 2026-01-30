#!/bin/bash

# Function to get weather with humidity
get_weather() {
    # wttr.in format: %c=weather condition, %t=temperature, %h=humidity
    weather=$(curl -s "wttr.in/?format=%c+%t+%h" 2>/dev/null)
    if [ -z "$weather" ]; then
        echo "N/A"
    else
        echo "$weather"
    fi
}

# Function to get crypto prices
get_crypto() {
    # Using CoinGecko API (free, no API key needed)
    local data=$(curl -s "https://api.coingecko.com/api/v3/simple/price?ids=bitcoin,ethereum,tether&vs_currencies=usd,eur" 2>/dev/null)

    if [ -z "$data" ]; then
        echo "N/A"
        return
    fi

    # Parse JSON using grep and sed (basic parsing)
    local btc_eur=$(echo "$data" | grep -oP '"bitcoin":\{[^}]*"eur":\K[0-9.]+' | head -1)
    local eth_eur=$(echo "$data" | grep -oP '"ethereum":\{[^}]*"eur":\K[0-9.]+' | head -1)
    local usdt_usd=$(echo "$data" | grep -oP '"tether":\{[^}]*"usd":\K[0-9.]+' | head -1)
    local usdt_eur=$(echo "$data" | grep -oP '"tether":\{[^}]*"eur":\K[0-9.]+' | head -1)

    # Format prices (shorten if needed)
    btc_eur=$(printf "%.0f" "$btc_eur" 2>/dev/null || echo "N/A")
    eth_eur=$(printf "%.0f" "$eth_eur" 2>/dev/null || echo "N/A")

    echo "BTC:€${btc_eur} ETH:€${eth_eur} USDT:€${usdt_eur}/\$${usdt_usd}"
}

# Function to get EUR/USD rate
get_eur_usd() {
    local data=$(curl -s "https://api.coingecko.com/api/v3/simple/price?ids=bitcoin&vs_currencies=usd,eur" 2>/dev/null)
    if [ -z "$data" ]; then
        echo "N/A"
        return
    fi

    local btc_usd=$(echo "$data" | grep -oP '"usd":\K[0-9.]+' | head -1)
    local btc_eur=$(echo "$data" | grep -oP '"eur":\K[0-9.]+' | head -1)

    if [ -n "$btc_usd" ] && [ -n "$btc_eur" ]; then
        local eur_usd=$(echo "scale=4; $btc_usd / $btc_eur" | bc 2>/dev/null || echo "N/A")
        echo "EUR/USD:${eur_usd}"
    else
        echo "EUR/USD:N/A"
    fi
}

# Function to get date and time with seconds
get_datetime() {
    date '+%a %b %d %H:%M:%S'
}

# Main loop
while true; do
    # Get weather (update every 30 minutes)
    if [ ! -f /tmp/weather_cache ] || [ $(($(date +%s) - $(stat -c %Y /tmp/weather_cache 2>/dev/null || echo 0))) -gt 1800 ]; then
        get_weather > /tmp/weather_cache
    fi
    weather=$(cat /tmp/weather_cache 2>/dev/null || echo "N/A")

    # Get crypto prices (update every 5 minutes)
    if [ ! -f /tmp/crypto_cache ] || [ $(($(date +%s) - $(stat -c %Y /tmp/crypto_cache 2>/dev/null || echo 0))) -gt 300 ]; then
        get_crypto > /tmp/crypto_cache
        get_eur_usd > /tmp/eurusd_cache
    fi
    crypto=$(cat /tmp/crypto_cache 2>/dev/null || echo "N/A")
    eur_usd=$(cat /tmp/eurusd_cache 2>/dev/null || echo "N/A")

    # Get current date/time with seconds
    datetime=$(get_datetime)

    # Set the status bar
    xsetroot -name " $weather | $crypto | $eur_usd | $datetime "

    # Update every 1 second to show seconds
    sleep 1
done
