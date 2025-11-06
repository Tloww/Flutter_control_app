<?php
if (isset($_POST['angles'])) {
    $angles = $_POST['angles'];
    echo "Received Angles: " . $angles;
} else {
    echo "No angles received.";
}
?>
