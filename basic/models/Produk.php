<?php

namespace app\models;

use Yii;


/**
 * This is the model class for table "produk".
 *
 * @property int $id_produk
 * @property string|null $nama_produk
 * @property int|null $harga
 * @property int|null $kategori_id
 * @property int|null $status_id
 *
 * @property Kategori $kategori
 * @property Status $status
 */
class Produk extends \yii\db\ActiveRecord
{


    /**
     * {@inheritdoc}
     */
    public static function tableName()
    {
        return 'produk';
    }

    /**
     * {@inheritdoc}
     */
    public function rules()
    {
        return [
            // Poin 7: Semua kolom di bawah ini WAJIB diisi (required)
            [['id_produk', 'nama_produk', 'harga', 'kategori_id', 'status_id'], 'required', 'message' => '{attribute} tidak boleh kosong.'],
            
            // Poin 7: Harga harus berupa angka (integer)
            [['id_produk', 'harga', 'kategori_id', 'status_id'], 'integer', 'message' => '{attribute} harus berupa angka.'],
            [['nama_produk'], 'string', 'max' => 255],
            [['id_produk'], 'unique'],
            [['kategori_id'], 'exist', 'skipOnError' => true, 'targetClass' => Kategori::class, 'targetAttribute' => ['kategori_id' => 'id_kategori']],
            [['status_id'], 'exist', 'skipOnError' => true, 'targetClass' => Status::class, 'targetAttribute' => ['status_id' => 'id_status']],
        ];
    }

    /**
     * {@inheritdoc}
     */
    public function attributeLabels()
    {
        return [
            'id_produk' => 'Id Produk',
            'nama_produk' => 'Nama Produk',
            'harga' => 'Harga',
            'kategori_id' => 'Kategori ID',
            'status_id' => 'Status ID',
        ];
    }

    /**
     * Gets query for [[Kategori]].
     *
     * @return \yii\db\ActiveQuery
     */
    public function getKategori()
    {
        return $this->hasOne(Kategori::class, ['id_kategori' => 'kategori_id']);
    }

    /**
     * Gets query for [[Status]].
     *
     * @return \yii\db\ActiveQuery
     */
    public function getStatus()
    {
        return $this->hasOne(Status::class, ['id_status' => 'status_id']);
    }

}
