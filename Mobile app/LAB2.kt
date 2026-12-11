package com.example.lab2

import android.annotation.SuppressLint
import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.systemBarsPadding
import androidx.compose.material3.Button
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import com.example.lab2.ui.theme.Lab2Theme

class MainActivity : ComponentActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        enableEdgeToEdge()
        setContent {
            Lab2Theme {
                GPACalculator()
            }
        }
    }
}

@SuppressLint("DefaultLocale")
@Composable
fun GPACalculator() {
    //ตัวแปรเก็บเกรด
    var grade1 by remember { mutableStateOf(value = "") }
    var grade2 by remember { mutableStateOf(value = "") }
    var grade3 by remember { mutableStateOf(value = "") }

    //ตัวแปรเก็บหน่วยกิต
    var credit1 by remember { mutableStateOf(value = "") }
    var credit2 by remember { mutableStateOf(value = "") }
    var credit3 by remember { mutableStateOf(value = "") }

    //ตัวแปรเก็บ result
    var result by remember { mutableStateOf(value = "0.00") }

    Column(
        modifier = Modifier
            .fillMaxSize()
            .systemBarsPadding()
            .padding(20.dp),
        horizontalAlignment = Alignment.CenterHorizontally,
        verticalArrangement = Arrangement.spacedBy(16.dp)
    ) { // ชื่อโปรแกรม
        Text(
            text = "โปรแกรมคำนวณ GPA",
            fontSize = 24.sp
        )

        Text(text = "รายวิชาที่ 1") //รายวิชาที่ 1
        Row(
            horizontalArrangement = Arrangement.spacedBy(10.dp)
        ) {
            OutlinedTextField(
                value = grade1,
                onValueChange = { grade1 = it },
                label = { Text("เกรด") },
                modifier = Modifier.weight(1f),
                singleLine = true
            )
            OutlinedTextField(
                value = credit1,
                onValueChange = { credit1 = it },
                label = { Text("หน่วยกิต") },
                modifier = Modifier.weight(1f),
                singleLine = true
            )
        }

        Text(text = "รายวิชาที่ 2")
        Row(
            horizontalArrangement = Arrangement.spacedBy(10.dp)
        ) {
            OutlinedTextField(
                value = grade2,
                onValueChange = { grade2 = it },
                label = { Text("เกรด") },
                modifier = Modifier.weight(1f),
                singleLine = true
            )
            OutlinedTextField(
                value = credit2,
                onValueChange = { credit2 = it },
                label = { Text("หน่วยกิต") },
                modifier = Modifier.weight(1f),
                singleLine = true
            )
        }

        Text(text = "รายวิชาที่ 3")
        Row(
            horizontalArrangement = Arrangement.spacedBy(10.dp)
        ) {
            OutlinedTextField(
                value = grade3,
                onValueChange = { grade3 = it },
                label = { Text("เกรด") },
                modifier = Modifier.weight(1f),
                singleLine = true
            )
            OutlinedTextField(
                value = credit3,
                onValueChange = { credit3 = it },
                label = { Text("หน่วยกิต") },
                modifier = Modifier.weight(1f),
                singleLine = true
            )
        }
        //ปุ่มคำนวณเกรด
        Button(
            onClick = {
                val g1 = grade1.toDoubleOrNull()
                val g2 = grade2.toDoubleOrNull()
                val g3 = grade3.toDoubleOrNull()
                val c1 = credit1.toDoubleOrNull()
                val c2 = credit2.toDoubleOrNull()
                val c3 = credit3.toDoubleOrNull()
                //ทำการตรวจสอบค่าว่ากรอกข้อมูลครบหรือไม่
                if (
                    (g1 != null) && (g2 != null) && (g3 != null) && (c1 != null) && (c2 != null) && (c3 != null) && (g1 in (0.0..4.0)) &&
                    (g2 in (0.0..4.0)) &&
                    (g3 in (0.0..4.0)) &&
                    (c1 > 0) && (c2 > 0) && (c3 > 0) && c1.isFinite() &&
                    c2.isFinite() &&
                    c3.isFinite()
                ) {
                    //กรอกข้อมูลครบถ้วนทำการคำนวณ
                    val totalScore = (g1 * c1) + (g2 * c2) + (g3 * c3)
                    val totalCredit = c1 + c2 + c3
                    val gpa = totalScore / totalCredit
                    result = String.format("%.2f", gpa)
                } else {
                    // หากไม่ถูกต้องแสดงข้อความบอก
                    result = "กรุณากรอกข้อมูลให้ถูกต้อง"
                }
            },
            modifier = Modifier.fillMaxWidth()
        ) {
            Text(text = "คำนวณเกรดเฉลี่ย")
        }
        // แสดงผลลัพธ์
        Text(
            text = "GPA = $result",
            fontSize = 24.sp
        )
    }
}
