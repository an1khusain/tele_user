const {onDocumentCreated} = require("firebase-functions/v2/firestore");
const {initializeApp} = require("firebase-admin/app");
const {getMessaging} = require("firebase-admin/messaging");
const {setGlobalOptions} = require("firebase-functions/v2");
const {logger} = require("firebase-functions");
initializeApp();
const msg = getMessaging();
setGlobalOptions({maxInstances: 10});

exports.sendOrderNotification = onDocumentCreated("Orders/{id}", (event) => {
  const topic = "orders";
  const id = event.params.id;
  const payload = {
    notification: {
      title: "New Order",
      body: "You have received a new order",
    },
    data: {
      key: "new order",
      value: id,
    },
    topic: topic,
  };
  msg.send(payload)
      .then((response) => {
        logger.log("order message sent");
      })
      .catch((error) => {
        logger.log("Error occurred: ", error);
      });
});
