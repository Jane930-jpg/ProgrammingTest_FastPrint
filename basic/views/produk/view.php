<?php

use yii\helpers\Html;
use yii\widgets\DetailView;

/** @var yii\web\View $this */
/** @var app\models\Produk $model */

$this->title = $model->id_produk;
$this->params['breadcrumbs'][] = ['label' => 'Produk', 'url' => ['index']];
$this->params['breadcrumbs'][] = $this->title;
\yii\web\YiiAsset::register($this);
?>
<div class="produk-view">

    <h1><?= Html::encode($this->title) ?></h1>

    <p>
        <?= Html::a('Update', ['update', 'id_produk' => $model->id_produk], ['class' => 'btn btn-primary']) ?>
        <?= Html::a('Delete', ['delete', 'id_produk' => $model->id_produk], [
            'class' => 'btn btn-danger',
            'data' => [
                'confirm' => 'Are you sure you want to delete this item?',
                'method' => 'post',
            ],
        ]) ?>
    </p>

    <?= DetailView::widget([
        'model' => $model,
        'attributes' => [
            'id_produk',
            'nama_produk',
            'harga',
            // Menampilkan nama_kategori melalui relasi getKategori()
            [
                'attribute' => 'kategori_id',
                'label' => 'Kategori',
                'value' => function ($model) {
                    return $model->kategori ? $model->kategori->nama_kategori : '-';
                },
            ],
            // Menampilkan nama_status melalui relasi getStatus()
            [
                'attribute' => 'status_id',
                'label' => 'Status',
                'value' => function ($model) {
                    return $model->status ? $model->status->nama_status : '-';
                },
            ],
        ],
    ]) ?>

</div>
