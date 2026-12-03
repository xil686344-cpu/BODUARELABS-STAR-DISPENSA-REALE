package dev.boduarelabs.dispensa

import android.app.Activity
import android.os.Bundle
import android.widget.*
import org.json.JSONObject
import java.io.File

class MainActivity : Activity() {
    private lateinit var file: File
    private lateinit var adapter: ArrayAdapter<String>
    private val rows = mutableListOf<String>()
    private val recipes = listOf(
        Triple("Spaghetti aglio e olio", listOf("pasta", "aglio", "olio"), ""),
        Triple("Frittata di cipolle", listOf("uova", "cipolla", "olio"), "")
    )

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        file = File(filesDir, "dispensa.json")
        val layout = LinearLayout(this).apply { orientation = LinearLayout.VERTICAL }
        val input = EditText(this).apply { hint = "Ingrediente in dispensa" }
        val addBtn = Button(this).apply { text = "Aggiungi" }
        val list = ListView(this)
        adapter = ArrayAdapter(this, android.R.layout.simple_list_item_1, rows)
        list.adapter = adapter
        addBtn.setOnClickListener {
            val v = input.text.toString()
            if (v.isNotBlank()) { addPantry(v); input.text.clear() }
        }
        layout.addView(input); layout.addView(addBtn); layout.addView(list)
        setContentView(layout)
        refresh()
    }

    private fun readPantry(): MutableList<String> {
        if (!file.exists()) return mutableListOf("pasta", "aglio", "olio")
        return try {
            val a = JSONObject(file.readText()).getJSONArray("pantry")
            MutableList(a.length()) { a.getString(it) }
        } catch (e: Exception) { mutableListOf() }
    }

    private fun addPantry(v: String) {
        val p = readPantry()
        if (!p.contains(v)) p.add(v)
        file.writeText(JSONObject().put("pantry", org.json.JSONArray(p)).toString())
        refresh()
    }

    private fun refresh() {
        rows.clear()
        val have = readPantry().map { it.lowercase() }.toSet()
        rows.add("DISPENSA: " + readPantry().sorted().joinToString(", "))
        for ((title, needs, _) in recipes) {
            val miss = needs.filter { it !in have }
            rows.add(if (miss.isEmpty()) "PRONTA · $title" else "$title — manca: ${miss.joinToString(", ")}")
        }
        adapter.notifyDataSetChanged()
    }
}
