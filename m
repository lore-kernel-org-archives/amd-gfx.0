Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54BFC606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 01:06:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=TRbfXww1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 51BB910EC6F;
	Mon, 28 Dec 2026 01:06:13 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012036.outbound.protection.outlook.com
 [40.93.195.36])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 957A210EC71;
 Mon, 28 Dec 2026 01:06:07 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Vah3ixbdyvupWJer3AzCKfSfCLFtNHlIEOYejHtzwTwzZq/QLYm/+R2QeU5OHZ05v6muFzP2i9rSynxME7az2LNwiaCNf5KORA6Uw2dLju2cLzBeOxMI0k+ywaiHkLGbPDHIQFMXGhuBh5Fvx1e0mudhkE4j9xOQGOlnGfPAPSJqvGGo8TN62PCAXA5VlxRJUAgGDKuWgkm/4MkWWnmmUfbO86P4rtRp9+C3U4UtQerPv/OvFuAILyGnqt6KE8iE4wcJWuKVQ93IQH1REzMXBW44QxbknHBotIokYnadstWIUvrd6bN6i4dVJvxr0mtabPkqBynwOZyeIZACJbqwEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TssxKoK8GCdcJ6r+CkudgFtC5l+iSBZaZtiQV4hqDYY=;
 b=MlZjFY06O4ayImKQ7hZa3AhVcD0Z/XXBbbg7nhRS5HeTcWPN6rQb8lq1AAS4Wevq+YUfIBFLQfsDK0aClQn0n3Nq1yi/UFy2d5lGh/4Vi026vVZF74FZCQVX6t45TufkxEMOyv5jp5/PxHwE7Z2m2vG/AK0Xpsv7wmaMFVjGDeMJLsYEugP39ygDXNUP26HzC45kLK10+XVJn1qJIqjqzOjP0UTx1cj6YShTFsY7Kw7yrx3HnkwqmT7rpeuX+nMCYr6gDZCAtIFoex1WTCMAfkR5svZQWGdrKRH5C20prBaY8Zk9DYXwZ7GjRx0zJfsXKSTa7Fpu2z4VoNrydSCqxw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TssxKoK8GCdcJ6r+CkudgFtC5l+iSBZaZtiQV4hqDYY=;
 b=TRbfXww12ca0272hq98vwrCmhTzHVYnjCBbB/PYW2EbXH8p3LMAFSYJ246xA3OGHyn23T3QrwLrOxYpsQQzbMSnSfOcpRyLwzNr4w21LhYPBLNOjfX7b8DOqGMOcoOAJub5dxtZCRTZCRjw+x7rWJXfdVmIzkibyEvXiyAAPpVo=
Received: from MW3PR12MB4572.namprd12.prod.outlook.com (2603:10b6:303:5e::7)
 by DS6PR12MB262455.namprd12.prod.outlook.com (2603:10b6:8:530::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 01:06:04 +0000
Received: from MW3PR12MB4572.namprd12.prod.outlook.com
 ([fe80::79cb:c567:1825:51fc]) by MW3PR12MB4572.namprd12.prod.outlook.com
 ([fe80::79cb:c567:1825:51fc%5]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 01:06:04 +0000
From: "Mu, Zihao" <Zihao.Mu@amd.com>
To: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
CC: "Deucher, Alexander" <Alexander.Deucher@amd.com>, "Koenig, Christian"
 <Christian.Koenig@amd.com>, "Zhang, Ning(Jason)" <Ning.Zhang2@amd.com>,
 Thadeu Lima de Souza Cascardo <cascardo@igalia.com>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>
Subject: [RFC PATCH] drm/amdgpu: wait for a PT move if SDMA dependency
 insertion fails
Thread-Topic: [RFC PATCH] drm/amdgpu: wait for a PT move if SDMA dependency
 insertion fails
Thread-Index: Ad2VQlgik7cqquqmQxK9coHkeGdgXg==
Date: Mon, 28 Dec 2026 01:06:04 +0000
Message-ID: <MW3PR12MB457258F29777F4C23E7555CD9E22A@MW3PR12MB4572.namprd12.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-exchange-messagesentrepresentingtype: 1
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW3PR12MB4572:EE_|DS6PR12MB262455:EE_
x-ms-office365-filtering-correlation-id: aa312f93-545a-471c-cfbc-08df647ebf18
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|261223233116899003|23010399003|1800799024|366016|376014|18002099003|38070700021|10067099003|261009223027099003|261021121427099003|261102123227099003|261022105027099003|261028144727099003|261021123027099003|261026140227099003|261022075727099003|11063799006|56012099006;
x-microsoft-antispam-message-info: q660ASirCr0y0kDHC2Lwwo4/rSa8by4+KC8f28KJ1riHwFfsMAubNina7tD7axUoy7LEnPlbTgCi4zXnmTjdX58dFmsPwAbO2nV4HtGtxx9YVuk/0WeBBX37c7N+pQFpijw7e0KipjI5Qbz8swPnAfQT8yudtr8BWpBfGlpT9BmVT9sjDLclwLgvgNutoysqdKhMX7+XFcseTgxoiu8l1fZZ9zYpXXAAzqq1t8hmPeNjQ+n1qZirRN4HbjW9qWz/xvgjmZZwhFZeueia7tVGtUVRrVDkKGrrmMcrGsyK3vzyEXCpT8kYf+Ta5G/XXutY9wNkcAVpPCyeg/S4tUlQOtIi67cuSj6VGURQdAD4iK/rVrh2AyKPHK86tnxZKX/2O/ZhfMJEzYb8QQU9E+oyTD6wh2B5mlZb94cXtIQlscDC9oqJ7U+DZWHA/0YEkbzLtxs8jqk1G44HHhMbn8DzI/RPjFEX22yX9s7ne+SEznGJ+jFvKekBW/4O821g907TwN9nyYxbkM1eCAG7OGHvflq1SBGxMisVcbrZe1qzAo4xswd4WF+M1yjBfJnHURGsmibcUf5Kqho5rhNeRryTF9039yARDx7vANx2pHFg9BmoHKtQSKInpzywBxNGYehaX07NUAkO4vY4+jkbXOp3h7/ZncftYlkiuDe+3LuvwRT/eYUOkyIGUpISxEnM16CWdbLEDw8RM0atdBhYB+vLLg==
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW3PR12MB4572.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(23010399003)(1800799024)(366016)(376014)(18002099003)(38070700021)(10067099003)(261009223027099003)(261021121427099003)(261102123227099003)(261022105027099003)(261028144727099003)(261021123027099003)(261026140227099003)(261022075727099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?3xB7geGlhCNIqXjT+giZu67on/J5ZzwQaCwovJ1SbR5SxEnw49jStIcK+ubF?=
 =?us-ascii?Q?497WA8uYzixLjB7ZJrF5aMJvJQdfCPNpQlORy8DMZGG9iplpWefyVveox+dn?=
 =?us-ascii?Q?afarBlX9piNtc53fo9dIXieeleiyvf18Wu6m0B1EuoiDoa9WTFw42wzhBX40?=
 =?us-ascii?Q?yVChTF45Y+Mhnh64cFXtcWU5Vu1nx4DYnhGsIHEWq5JMqjgl6fSJsPUDQB6n?=
 =?us-ascii?Q?k0t3ADU+0fZr1t6GoInaS6uA+uQJkhzZdgb1RwqqanvWknGXcRtLDTXdtoyc?=
 =?us-ascii?Q?V7N8ZRUYzVxZHMmXGuXyya/Q1QqwOnyfXSXFK2lLpZwtnpGlk8vq4TzwmLbM?=
 =?us-ascii?Q?ZYHfM+8sCEucIu5U6KFO2rClVfAbgcbdaF+gW4TdBmON2YaVpg1jKaMfFPrg?=
 =?us-ascii?Q?Cus9B45hVHeDb0zLqcvBbMpp5AAffqg4uOeepBRBLGna8XABsqLjcTRwWnj2?=
 =?us-ascii?Q?W2iwWf9+Bp6WYhlokTG2tpXKAzbzYCWgKhxQSCQR2J47/V3QuT+7q/9GyQbz?=
 =?us-ascii?Q?qAK98ePHIUlstOZ4/phUeHfGo3947nJCVHFaU/tg/kqjzelA07+yanZ9odDR?=
 =?us-ascii?Q?G/WjAhO2OfV1fueb/v3TjYIWPzKLUIF5j5i8TyOGtwpI7zdOIXCLyAzxW5c6?=
 =?us-ascii?Q?BaZ2d50XRWzO7VRoiQ5ABnHkm34ilTXGqn2rNP4Va7t6vQHfGezw7+mMXuhU?=
 =?us-ascii?Q?QBazxRqJqgNhtlAXgS2ATXTOA5aVXpBdmgRf4eXtqa6slmJVitJoFYdJBDRp?=
 =?us-ascii?Q?IB+n3KdieUTSM8bWkeUCgQYeN6xSoBYNSH2xi6GtxdP62eYSCaZ//ZIZHSQs?=
 =?us-ascii?Q?naGvMoOdEj+7ggEglwscGQQhfTrdy1Mul8PNeNu8Fidn/J2juzpIdKhpFw5B?=
 =?us-ascii?Q?BWeBVorEkqlyV/1DWZOlezN+VNd6oFdUEAVxJD1ft/8UVgiGqA3r/vP+er5f?=
 =?us-ascii?Q?SFQRPuEJmmky+3y8SgF3LbbWHh1+H5pylvBBa0r5k4Y2LbTVgIdzySvu8h07?=
 =?us-ascii?Q?aTLYBvXgaenLdJCD2DELuF/cZ9UGRaXc1sHk8wCDxtJnBTzM2RnJ1rEfNMgx?=
 =?us-ascii?Q?7sL1lVE6ls8xqIgpYtZLDwN7f++Zb1qWj06OnlC/bfwgb2lm+LWKmVfN/Vq7?=
 =?us-ascii?Q?Lt0uAs7IiuOatznRWjG6hzsy8gUPgjj4k4WzUr7LXaKxv0IurlrOnIDRc+OI?=
 =?us-ascii?Q?xCNSYw70Uw91kEUcsjY2h8xoGuryd3fRdB35l+aGfjko26LesDxr6WLJTVs0?=
 =?us-ascii?Q?rYAdPrquo0wr+aQ9ZDNmEnQNE3pP3XvxqldwanEoLxMTkWXdiIQn8zOwxloM?=
 =?us-ascii?Q?y+RY1wOiJbxs13J/8GMk2UZ+f9MRcWZZiwYdJMxHuVKe9MTnBhXBXg+7peOg?=
 =?us-ascii?Q?8qRTHekwQccSbgXzUDmxA8rjeq8w0lCGAKLK/uz6DkGUwFaQehwDpwW0uW6+?=
 =?us-ascii?Q?Iyo4Myy/tSekcjNMA62dJhaFGxa26xQpap/8PF+vA1d2x10PhshVnPnwMj6z?=
 =?us-ascii?Q?q2R0776p9Wf/zaPEKU8+v0Le9YPZGNtPxqeDKMzbzzI7/2rIdticH7yzxRNV?=
 =?us-ascii?Q?LqxCLr+2SuByxu4YUyTP0j23pA0rN68HhZMWJaGNYE4o9+yfBg1/LSE+Wp3B?=
 =?us-ascii?Q?hM93/Dz+TLuRZMZMh9Sk7rfsBcH7RqEmnmBpSQjhbCkYeGm5ui3TTBl/erGP?=
 =?us-ascii?Q?uYKEzCLFXN+hvByJUxj/jRcJNdh9uNG4pgtXtr5mHr/QU11g?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW3PR12MB4572.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aa312f93-545a-471c-cfbc-08df647ebf18
X-MS-Exchange-CrossTenant-originalarrivaltime: 28 Dec 2026 01:06:04.4197 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 7NqlNLUouxwIzu2yrE2+Yb4mZTYJf6pwPdoC61aKdrC8wYXMgTJIjkP2l6AHOiyE
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR12MB262455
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Zihao Mu <zmu@amd.com>

amdgpu_vm_sdma_update() records page table move fences in the SDMA job
before encoding any PTE writes. If the scheduler cannot grow the job's
dependency array, the update returns early. The PTE walker discards
that return value and advances to the next batch. A range update can
therefore report success with entries from the failed batch unwritten.

Wait for that move synchronously when dependency insertion fails, then
encode the writes. The unlocked reservation iterator holds a reference
to the fence and drops RCU across the loop body. The scheduler consumes
the additional reference on both success and failure. A successful
insertion keeps the usual asynchronous path. Return any error from the
wait before touching the page table.

Signed-off-by: Zihao Mu <zmu@amd.com>
---
RFC for the dependency-array allocation failure in the SDMA backend.
Is a synchronous wait for the KERNEL fence acceptable here while the VM
eviction lock is held, including for an immediate fault update?

A source-extracted range model on the base below returned success with
a missing PTE before this change. It wrote all entries with this change.
The scheduler, allocator, fence signaling and hardware are simulated.
Replacement IB allocation failure is a separate path.

 drivers/gpu/drm/amd/amdgpu/amdgpu_vm_sdma.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_sdma.c b/drivers/gpu/drm/=
amd/amdgpu/amdgpu_vm_sdma.c
index a5ed5017533..ffd0688cfd8 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_sdma.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm_sdma.c
@@ -225,8 +225,13 @@ static int amdgpu_vm_sdma_update(struct amdgpu_vm_upda=
te_params *p,
 	/* Wait for PD/PT moves to be completed */
 	dma_resv_iter_begin(&cursor, bo->tbo.base.resv, DMA_RESV_USAGE_KERNEL);
 	dma_resv_for_each_fence_unlocked(&cursor, fence) {
-		dma_fence_get(fence);
-		r =3D drm_sched_job_add_dependency(&p->job->base, fence);
+		r =3D drm_sched_job_add_dependency(&p->job->base,
+						 dma_fence_get(fence));
+		if (!r)
+			continue;
+
+		/* Wait on the iterator's reference before encoding PTEs. */
+		r =3D dma_fence_wait(fence, false);
 		if (r) {
 			dma_resv_iter_end(&cursor);
 			return r;

base-commit: 1fe77ae4352dad3841cca7eba06b14d7e08d4147
