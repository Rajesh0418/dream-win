//getting html element id
const lotteryPrize = document.querySelector(".lotteryPrizes");
const reward = document.getElementById("reward")
const resultbtn = document.getElementById("resultbtn")

// audio tracks
let rollCard=new Audio("audios/randomCards.wav")
let gameCompleted=new Audio("audios/wonSound.wav")

// array for card boxes
const lotteryPrizes = [
    "₹100",
    "Laptop",
    "Smartphone",
    "Tablet",
    "Smartwatch",
    "Wireless Earbuds",
    "Bluetooth Speaker",
    "Gaming Headset",
    "Fitness Band",
    "Power Bank",
    "Portable Hard Drive",
    "USB Flash Drive",
    "Wireless Mouse",
    "Mechanical Keyboard",
    "VR Headset",
    "Drone",
    "₹500",
    "Digital Camera",
    "Smart TV",
    "Mini Projector",
    "AirPods",
    "Gaming Console",
    "Gift Voucher ₹500",
    "Disney+ Subscription",
    "Movie Tickets",
    "Dinner for Two",
    "₹1000",
    "Shopping Voucher",
    "Amazon Gift Card",
    "Netflix Subscription",
    "Gift Voucher ₹1000",
    "Gym Membership",
    "Coffee Mug",
    "Recharge Coupon ₹200",
    "T-shirt",
    "Backpack",
    "Travel Bag",
    "Water Bottle",
    "Perfume",
    "Sunglasses",
    "Wrist Watch",
    "Spotify Subscription",
    "Smart Home Speaker",
    "Board Game",
    "E-Book Reader",
    "₹200",
    "Flipkart Gift Card",
    "Portable Fan",
    "LED Desk Lamp",
    "Recharge Coupon ₹100",
];

// adding the each single card as table for every card
lotteryPrizes.forEach((value, index) => {
    const prizeTicket = `<div class="singlePrize" id=${index}>${index+1}</div>`;
    lotteryPrize.insertAdjacentHTML("beforeend", prizeTicket);
});


// result handler
resultbtn.addEventListener('click',() => {

   var balanceEle=document.getElementById("availablebalance");
   var balance=balanceEle.textContent

   if(parseFloat(balance)<500){
      alert(`Your available balance is ${balance}. Please maintain a minimum of 500 rs balance.`)
      return
   }

   var newBalance=balanceEle.textContent=parseInt(balance)-50
   updateBalance(newBalance)

    document.querySelectorAll(".singlePrize").forEach((card, index) => {
        card.textContent = index+1; // when they clicks the button again actually it keeps the previous prize data...so,to avoid that we used this
        card.classList.remove("winningPrize", "randomFor5Sec");
    });

    reward.textContent = "Please wait..."
    let counter = 0
    let intervalId = setInterval(() => {
        // playing tick sound for each second
        rollCard.pause()
        rollCard.currentTime=0
        rollCard.play()
        counter++;

        // adding and removing the tension boxes for each second
        let randomNo = Math.floor(Math.random() * 50) + 1
        for (let i = 1; i <= 50; i++) {
            if(i===randomNo) {
                document.getElementById(randomNo - 1).classList.add("randomCards")
            }
            else{
                document.getElementById(i - 1).classList.remove("randomCards")
            }
        }

        // if it reaches to 5 seconds then it will shown the actual drawn no. by chaning the result box
        if (counter === 5) {
            // drawn card
            let drawnNo = Math.floor(Math.random() * 50) + 1
            reward.textContent = `You got ${drawnNo} and Your prize is ${lotteryPrizes[drawnNo - 1]}`
            document.getElementById(randomNo - 1).classList.remove("randomCards")
            let textResult=document.getElementById(drawnNo - 1)//used to add class to the HTML element
            textResult.classList.add("winningPrize")
            textResult.textContent=`${drawnNo}. ${lotteryPrizes[drawnNo-1]}`
            gameCompleted.pause()
            gameCompleted.currentTime=0
            gameCompleted.play()
            clearInterval(intervalId);
        }
    },1000);
});

async function updateBalance(newBalance) {
  const response = await fetch("/updatebalance", {
    method: "POST",
    headers: {
      "Content-Type": "application/json"
    },
    body: JSON.stringify({ balance: newBalance }) // ✅ wrap in object
  });
  const result = await response.text();
}
