let count = 0;

let display = document.getElementById("count");

// Increment function
function increment() {
    count++;
    updateCounter();
}

// Decrement function
function decrement() {
    count--;
    updateCounter();
}

// Reset function
function reset() {
    count = 0;
    updateCounter();
}

// Update counter and color
function updateCounter() {

    display.innerHTML = count;

    if (count > 0) {
        display.style.color = "green";
    }
    else if (count < 0) {
        display.style.color = "red";
    }
    else {
        display.style.color = "black";
    }
}