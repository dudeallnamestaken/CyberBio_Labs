import cv2
from ultralytics import YOLO

# Import model
print("AI model is downloading...")
model = YOLO("/app/Models/yolov8n.onnx")

# Open the cam (0 is the mounted laptop cam)
cap = cv2.VideoCapture(0)

if not cap.isOpened():
    print("Error: Cam could not be opened.")
    exit()

print("System activated. To exit press 'q'. ")

while True:
    # Scan a frame from the cam
    ret, frame = cap.read()
    if not ret:
        break

    # Send the frame to the AI
    results = model(frame, verbose=False)

    # Draw the results on the pic (boxes, names)
    # annotated_frame == the pic the annotations draw on it
    annotated_frame = results[0].plot()

    # Show on the monitor
    cv2.imshow("Annotated Frame", annotated_frame)

    # If 'q' is pressed exit
    if cv2.waitKey(1) & 0xFF == ord('q'):
        break

# Clear
cap.release()
cv2.destroyAllWindows()
