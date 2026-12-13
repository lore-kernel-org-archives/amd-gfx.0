Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE265606A327
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 17:40:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=BidP0YD6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8443A10F236;
	Sun, 13 Dec 2026 17:40:23 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010068.outbound.protection.outlook.com
 [40.93.198.68])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3F4AC10F22F
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 17:40:17 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sPiBkwBwOmqyI36Yt+I1RBbsH4i3WaBQITLQMLBvD/SO5Wv8s2bHwD+4L1MpXGK6bwcckS0OXh6YldzFedPH4Vt2nAkfeIJh9ncW9toVMflsG5x6LOde5rO974tL5VGcD9L3bMD30HK4ulsjnCNo1ET7XwBx5orN3g8+0QMsmUhCk+5zwGsFsOJP3WifwkPSkvqpDUfjWRnD74YADQ3JLtOOGQ8uVU0MpIJy/cQwL35DbvHYsOFUnFvluSegtn3vX2DUyUbEtUB/VuKf7GR1bQSFL3AQbFtjnsgv2GvsdoNY/TsCxfu0s4gab5GyDqf5ij2YW6t1r8lS6Wpu66hu9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=T0VK4sAY80mAYXMCfsxx6xpMdiGmSBa/fVrtD9RXFIA=;
 b=lFBYRKpktkL1P2GF1Q8/FnO+Mrkr9o3VhP4TrRqsEYaGyS9j18Jytwb4JWqslksPE4siD7+jghkJRMGt91oN34nmZiSl2G9RXoPlpccqfnHcWQvzla0ihO8IjIDU9Zy6PsE21E5UwSk76Rjke3ikNQpbZqW7zTwmxgdp7qnl5kgqAjXlyXvl/8KNppZjISEXyIPzJVHCfA00xjy6Kb4iuwqztu86dmBJ2hI1TIW+MajGAv2ffNTgIQGcSIacbhRPN8Kwf2Xu+c0v0lyQEFjGdXzV5k01WTd0Njcs/FoGmqI/deBIvtDd0x3wTckABuyFXWpgGaLR8k6E42BKZmwNIw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=T0VK4sAY80mAYXMCfsxx6xpMdiGmSBa/fVrtD9RXFIA=;
 b=BidP0YD6O5KofCeG6E3Htg4Um8arWkLhugVIcYJk0VCI7W5h/tXOycZHHaZgs7s7/aIed14cMC3gYqB56CZwFUmeWNUrSOgubYgKjFM4GpnA9wklBUkq9OIDu4DN5WSLiTmqb2MJllHtVYsB3WuP1BIkHzkx59uv/t8cXw27S0o=
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by SA3PR12MB7950.namprd12.prod.outlook.com
 (2603:10b6:806:31c::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 13 Dec
 2026 17:40:08 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Sun, 13 Dec 2026
 17:40:08 +0000
From: "Vallem, Praneeth" <Praneeth.Vallem@amd.com>
To: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
CC: "Kuehling, Felix" <Felix.Kuehling@amd.com>, "Deucher, Alexander"
 <Alexander.Deucher@amd.com>, "Koenig, Christian" <Christian.Koenig@amd.com>,
 "Yang, Philip" <Philip.Yang@amd.com>, "Averineni, Sai Ankith"
 <SaiAnkith.Averineni@amd.com>
Subject: [PATCH v4 3/5] drm/amdkfd: reject AQL_QUEUE_MEM for DOORBELL and
 MMIO_REMAP BOs
Thread-Topic: [PATCH v4 3/5] drm/amdkfd: reject AQL_QUEUE_MEM for DOORBELL and
 MMIO_REMAP BOs
Thread-Index: AQHdiyj+9JdKZgq/o0avCmUBXmfmTg==
Date: Sun, 13 Dec 2026 17:40:08 +0000
Message-ID: <ca9457b0771f4bef09f0428f260617f314140a79.1797143530.git.praneeth.vallem@amd.com>
References: <cover.1797143530.git.praneeth.vallem@amd.com>
In-Reply-To: <cover.1797143530.git.praneeth.vallem@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LV2PR12MB903269:EE_|SA3PR12MB7950:EE_
x-ms-office365-filtering-correlation-id: d3fb8c86-0296-4263-c0cd-08df59402166
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|11063799006|261022105027099003|261022075727099003|261021123027099003|261021135927099003|261021121427099003|261026121527099003|261026140227099003|38070700021|18002099003|22082099003|56012099006|261009223027099003|261009221227099003|261028144727099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info: I11R3+ts2nZTU5GqCCcSfQ1RYLcGngJKo2tjIpJa9h67AyF2lMwvZ4D2ptk/MlOZjHpHBMszUZK3Wv96cfL2Efurjv5JqhaFNbwzrat2s9mPLwrrqcfYiUXGY0Hg+PNISxFJz/EiwYyR96pIUSh9Pm8cRTSJww3huWb+LBPl8bZrsTohA+sGD98JZMgNZB03Cp1ibONvHCcRq6m/m0MEMxE7pY2R1wVCUYOa5dtajMKrvqr67Qg0qwrtGWLkhV7n+hrVCegG4Gs3kZZhtWkQwDpX5sqqioVzebFEM9Bqqr8xN2i1L5A/9npMgFVBwbhlB2wK3ps4QjKyrRRz3JUgzeARZdn20yE+7K7UIBeRkBF3ZqwwDIsDklItRbcpmxMj9FAiYChZXZeXszAN0w6kTrxvfVIXL0+ClkjSfHN+tcYcGnwLtXmrwhxE4ebn7MW3bEbm2jWDnMhnbtiOXEM4uRknPmWthkhrcDvULEtmFJTZa+9WSFrg4qCxmJBkXTxYzOGIhKiccDxDARMkEqGTcRRfAYupj078AmLZ9xuuu/1J5GtaYMZLrkVYsU6hqiRsbQtsoZwLeDM4itGPlBvgCd/iP1tumgHpajWtEWmRYAMkIYfHT4pKCCu5oq/8yoGyufIpbLRzX12K9tZgWa8Rgn01EDku5IPV4qBBVl5n/Zbvp9jT4j7Wd4Fc3TABbz4kU8zNX5DNooH6TYOTZVHkCCAsvaCNkQJJ+83GQ4Xcigs=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR12MB903269.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(261022105027099003)(261022075727099003)(261021123027099003)(261021135927099003)(261021121427099003)(261026121527099003)(261026140227099003)(38070700021)(18002099003)(22082099003)(56012099006)(261009223027099003)(261009221227099003)(261028144727099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?8R0wEHKf2MoHkMiVN+kHibENVc9uthW37DCeCnLivSqmCzQRf8GSTVWGuL?=
 =?iso-8859-1?Q?gvCAAUtyQooNYX6+42MQHERQCNv0JXJG+fjj0j0M0Up9j3zBQeOUBBM74U?=
 =?iso-8859-1?Q?usg/uTpCv7TtUDlJW7wYlW7fVPgI+4NWVTRgTYuPVvd6MJRnfAkPTAFZyk?=
 =?iso-8859-1?Q?NoQkL3Rm7DpO4FH7B+hfrU5CoWdWVedhfskUPBpD/pzLbQ6m7CIevBUqPR?=
 =?iso-8859-1?Q?gmDqawVRomtp9bv3wFxhsAtkCBrbM/a8/ps/YZ0ed+JY4vPXfJ1COh25Qb?=
 =?iso-8859-1?Q?9KyPyOFoHXmLaQJN2IpHvvD5UDMcctCoV23S1wHB2Ot4ZT7/0516aZhUaK?=
 =?iso-8859-1?Q?UODPo/7v/yUAkDSGnZSgcPHtWkDgEiLc6j8pZIn1hNdOna0RUXQbcM+MmB?=
 =?iso-8859-1?Q?HKg6NQCgtnEmBT67pWo0CnUPZXxZtsrXQfKeujhk76HqtESWu+Kdeytq81?=
 =?iso-8859-1?Q?qVtmb9bJIOx12U0hmBYFsXL5ilhb1s4XC90Ey93Jk+jvhFGRQNNCMFoJ+y?=
 =?iso-8859-1?Q?zCSGz/HrhMyO5Nnf0vh9w+eK4PEj2S+R9tYh20a6doaplyoAYRIudjN5Np?=
 =?iso-8859-1?Q?XXON3BIa+qF4MYna1C3VL2JqXnQXYJpwnZa/JuaM3ppxkA6KEKDGLdUgfE?=
 =?iso-8859-1?Q?cccDE5DUa4EpBij4HWocReNYgWZj7IQ6zJ8lV3O9yy+qUa8kR7ZeXlZ4e5?=
 =?iso-8859-1?Q?nMe0v8w8VO/rBYyB4qGvMCAboH+B1vIjH5U177lmp6MhVCYnvzP7sKn80i?=
 =?iso-8859-1?Q?0o+Zalj3DQqcmKzoymoQ+8EixfPbhEBuD4MI2L/iPlbDRaa0O+Lw/KvkFS?=
 =?iso-8859-1?Q?VXFy6gs3Jk64w5t5EGm7XMwcnw8C4I1Z696rk7JblRepL+vZYf3Pf+elnB?=
 =?iso-8859-1?Q?57ErzY/CNQIjCofm5lkqb3PYFYFgPrI+AJUUDS/wl4tYXhPXio5VqTNJvM?=
 =?iso-8859-1?Q?wR54V0orybrzB9Tabk+uOSfNwyd8xuzQYibwonGw0EIffbnKMGua0WJSDa?=
 =?iso-8859-1?Q?ZZ2rDWnstBxQr5lMS59b4zea99j1On6Fv/OiqJ3ggHeGUUbi4VrVbnoire?=
 =?iso-8859-1?Q?swTybFZUaG3b4Z5EhcvMLoRJtiYEo4/f3/IxeeeConJXDLX46kR0YCmAcU?=
 =?iso-8859-1?Q?zI/62GVVIOhjyweBFt2uxIrt1NsXNhB8nZZVPSdWDmPs4KDRPKO5nSHIMm?=
 =?iso-8859-1?Q?1EsE5qIxvSgYlo+lbaX050scwZTmCejanITWTKg7JoAbg059ZZx4DUwdhh?=
 =?iso-8859-1?Q?saTTj9/QAqHNG53i1t0nB1hUBK4BDqDw0/52r6mWNi6Mi4yVdC3oi1IhzW?=
 =?iso-8859-1?Q?ElFmH+5ocDwYUlw8A/52SbEusJhQd8uVk5TKkdv/Dw5xyysKaG/wmDvA+K?=
 =?iso-8859-1?Q?wAaYIVyzQRu6EZtOH0zgCdYvTJV1VrBcmSHQgGlDvwRYAmHjUhbo1nj9ZA?=
 =?iso-8859-1?Q?9QqBCki7iArtsJvrW6d8zaboW80rlEkhFZEwgSs52G+MnUgsWueRfXQIt7?=
 =?iso-8859-1?Q?uL4NTo/IirTnD9Et1nQE65MjvwAkk3JavSRYohI3DeY3hBZ+0VwUUCvO6p?=
 =?iso-8859-1?Q?mA3UfKZOml5EZJ2ci2A0G7D3ctWnuK8Q+EG/qthos4BCw6m1FiqQifOJwI?=
 =?iso-8859-1?Q?PzZGopQFupWpYJ4OMmpYf0kZdqTxPqcDRBGouLsUw7P9VoIfgcZZJnA6dP?=
 =?iso-8859-1?Q?3z6Ah40mimDXssmVCHIfNVSBDBQ3rmenJA4BBfl+0lqOSdQhTNoKpss/jf?=
 =?iso-8859-1?Q?MfChiCUZMzwc8x6FqpsHWHrJPu448PbHG2z9CbKk3txgzy?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d3fb8c86-0296-4263-c0cd-08df59402166
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Dec 2026 17:40:08.0488 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 5T5TM3m+S0uBTv5+8qsG1POP6w+Vg+Dlte7GBLqDW16Kxp9NzvTJsFN/ksp/teXt
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB7950
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

amdgpu_amdkfd_gpuvm_alloc_memory_of_gpu() builds the SG table of a=0A=
DOORBELL or MMIO_REMAP BO from the full requested size, then halves the=0A=
size for AQL_QUEUE_MEM before it creates the BO. With DOORBELL |=0A=
AQL_QUEUE_MEM and the two-page doorbell slice, the BO has one page and=0A=
its SG table two. Pinning it at alloc makes=0A=
drm_prime_sg_to_dma_addr_array() find more SG pages than the BO's DMA=0A=
address array holds: it fills the array, warns and returns an error=0A=
that the bind ignores. The ioctl still returns 0, with a BO that covers=0A=
only half of the process doorbells. Any process that can open /dev/kfd=0A=
and a render node can do this, and with panic_on_warn=3D1 it takes the=0A=
machine down. A reproducer that allocates DOORBELL | AQL_QUEUE_MEM=0A=
with the doorbell slice size gives:=0A=
=0A=
  WARNING: drivers/gpu/drm/drm_prime.c:1089 at drm_prime_sg_to_dma_addr_arr=
ay+0x84/0xc0=0A=
  RIP: 0010:drm_prime_sg_to_dma_addr_array+0x84/0xc0=0A=
  Call Trace:=0A=
   amdgpu_bo_move+0x213/0x840 [amdgpu]=0A=
   ttm_bo_handle_move_mem+0xb6/0x160=0A=
   ttm_bo_validate+0xde/0x190=0A=
   amdgpu_bo_pin+0x13c/0x250 [amdgpu]=0A=
   amdgpu_amdkfd_gpuvm_pin_bo+0x78/0x1c0 [amdgpu]=0A=
   amdgpu_amdkfd_gpuvm_alloc_memory_of_gpu+0x69e/0xa30 [amdgpu]=0A=
   kfd_ioctl_alloc_memory_of_gpu+0x314/0x530 [amdgpu]=0A=
=0A=
AQL queue memory is ordinary memory mapped twice, which does not apply=0A=
to doorbells or MMIO, and user space never sets AQL_QUEUE_MEM on these=0A=
BOs. Reject the combination with -EINVAL, next to the existing size=0A=
check for the SG table.=0A=
=0A=
Fixes: b408a548846f ("drm/amdkfd: Add support for doorbell BOs")=0A=
Co-developed-by: Sai Ankith Averineni <SaiAnkith.Averineni@amd.com>=0A=
Signed-off-by: Sai Ankith Averineni <SaiAnkith.Averineni@amd.com>=0A=
Signed-off-by: Praneeth Vallem <praneeth.vallem@amd.com>=0A=
---=0A=
 drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c | 6 +++++-=0A=
 1 file changed, 5 insertions(+), 1 deletion(-)=0A=
=0A=
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/gpu=
/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c=0A=
index a6616447abc8..143f30a4c38d 100644=0A=
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c=0A=
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c=0A=
@@ -1790,7 +1790,11 @@ int amdgpu_amdkfd_gpuvm_alloc_memory_of_gpu(=0A=
 		} else if (flags & (KFD_IOC_ALLOC_MEM_FLAGS_DOORBELL |=0A=
 				    KFD_IOC_ALLOC_MEM_FLAGS_MMIO_REMAP)) {=0A=
 			bo_type =3D ttm_bo_type_sg;=0A=
-			if (size > UINT_MAX)=0A=
+			/* The SG table covers the full size, so the AQL=0A=
+			 * halving below would make it larger than the BO.=0A=
+			 */=0A=
+			if (size > UINT_MAX ||=0A=
+			    (flags & KFD_IOC_ALLOC_MEM_FLAGS_AQL_QUEUE_MEM))=0A=
 				return -EINVAL;=0A=
 			sg =3D create_sg_table(*offset, size);=0A=
 			if (!sg)=0A=
-- =0A=
2.43.0=0A=
=0A=
