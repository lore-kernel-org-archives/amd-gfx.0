Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3880606A31D
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 20:01:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=n36YPMln
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 70B1D10EB54;
	Sun, 13 Dec 2026 20:01:25 +0000 (UTC)
Received: from PH7PR06CU001.outbound.protection.outlook.com
 (mail-westus3azon11010059.outbound.protection.outlook.com [52.101.201.59])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2CE7910EA28
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 20:01:19 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Dx/eBwsIZmxzVcnnkH4x7dw7bQ8gI0UjBHWYqXbViaWSj9dCcv8q0JiRAd+i/26hKRYQvu/pe+e1dN8kcQICDbAG//4Ut76+WP0cQb1vWe38+YU1STvvGqKCNzJlJ4KRUGglh0pqijQ5OMmGD1c0JUE//w2emozQsGDr0NFArdX7CjpvhP64ENrGYtnMQ6g6YIuJ5NDV03ksoceKYHEIDaz7qiwvMR2xt6/zMWfFan8fUeoBm1NOrAXFgyQLpOnoqncm+GV1eFRHe1d8dQWQz3SYYsazwXCqOPkKbrUiJ/xfAIjwrqOM+Q/BF2S5t0gEYt1ne2aySaTwpODfJXt9ZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4Fn8x8TRG6uZZT24jfZA9b5AlthnfpjxAbx99bmk5vQ=;
 b=mt6w3/plYPtrSqyDexcEvOBel+8M5/EQU+WOGBl7L1f5tdA72u0hYcw8RqTN0WAQ7apawHgfaat5wW1L/R6oACsR7Fq9Huv2IJNzb7yxbSm1t8I6N6fDHW9jzexD4sJI5NCMUuXMFhZ9KY1PIxmYeFeZ2sJv7ygF7nN3MN8dQHn/AS24FVu3BIFDEcrxXs76zVj/lX6FzMsYHPIze8Wm3UNC3REMR79VtwgvbWQLtuvd7nJqMLNX3No5we5YPYR1x+z8ah84s2JJR3ozBwOc58QfiBHGIm5DwfPWYkrTwMSCgCbXY6ExzvHHuatlgljt9+duT8pHOy6Ujg0+BW6SLA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4Fn8x8TRG6uZZT24jfZA9b5AlthnfpjxAbx99bmk5vQ=;
 b=n36YPMlnXMYKKITd4pkRgCrJ+CdvKzechOP1aRZiwIli+ZpkiLYsm9DvF14fA6Lp9LCNpUEDjDw/5xmeHnnGaxnxJve5mPdrAZ91esWjc2u9hQ+R2msjIoSYHvPrnpRV/oqM0Dkftu+lwXmCA/SOX/SJ8Fpqjin8E3gmoAIgiTw=
Received: from MN0PR12MB5978.namprd12.prod.outlook.com (2603:10b6:208:37d::10)
 by BN7PPFFF39339DD.namprd12.prod.outlook.com
 (2603:10b6:40f:fc02::6eb) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Sun, 13 Dec
 2026 20:01:08 +0000
Received: from MN0PR12MB5978.namprd12.prod.outlook.com
 ([fe80::df7d:bdcf:b449:407b]) by MN0PR12MB5978.namprd12.prod.outlook.com
 ([fe80::df7d:bdcf:b449:407b%7]) with mapi id 15.21.0688.011; Sun, 13 Dec 2026
 20:01:08 +0000
From: "Dong, Ruijing" <Ruijing.Dong@amd.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
Subject: RE: [PATCH v4 7/9] drm/amdgpu: wire NVE into IP discovery
Thread-Topic: [PATCH v4 7/9] drm/amdgpu: wire NVE into IP discovery
Thread-Index: AQHdiZ31AaXxK2Ex8UOaAG0gKfAjYbda+HoAgABgdwA=
Date: Sun, 13 Dec 2026 20:01:08 +0000
Message-ID: <MN0PR12MB59786D43518ED45A303956DD95512@MN0PR12MB5978.namprd12.prod.outlook.com>
References: <20261211183129.3936196-1-ruijing.dong@amd.com>
 <20261211183129.3936196-8-ruijing.dong@amd.com>
 <sashiko-outbox-266814@kernel.org>
In-Reply-To: <sashiko-outbox-266814@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-13T19:13:51.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN0PR12MB5978:EE_|BN7PPFFF39339DD:EE_
x-ms-office365-filtering-correlation-id: 2fefb468-775c-4dda-cf8a-08df5953d3ef
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|5023799004|56012099006|11063799006|4143699003|261009223027099003|6133799003|38070700021|22082099003|18002099003|260925021311599003|260925022911599003|260925021911599003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info: 7vAR2CCak2DeX4YM3YvzW3YvDhv37fd1FrSH4EQJvnUR5PDjkETmlC+sbP7xDSkE0HcHa9Ed57x2bRxIxZI+d52PhkGZq0ewlfJkD4csOPaljB65aSz0pHqdmJ/AHWl4ACMLX1WZjgViMdlbhc6N7L5UHLaiBTrXiWQDQczRZturt6nZnN/Fm4U1h90jOf2G0MFjozyOe9DIXVP1feHa1hVZjrknI98KfexgL+f9W1t11Hh/QQg75dFk7OfJ3BhYRZYsR77IZJ/+f52QagtZq8vhxWIG1LqS1kSPdF0VI9EiD+vrRKmr08b0cvaHCDTWg8IlkSrlKYkZ5eowCJ7WpEo8s5ScqQ51hPWaGFz+nzFqry+1joBNVHWDXmP10BbcKJZ4EyV+OZlCMr5Kd50A8wZC5zrrUuoiYdxtDm/WYs0woU6mRDXEy2eaDnb6U47qOFZZaBRqvrUvuv5R+Hhusq1zdP2SFju6y/UqOhQ8k08evZh8J2UWBAr2FevGgtV86UIKge86u+u63IoO1f0KBxeFyQJ9cXyvYtSb0qqEM5OLXvtyZnXvPbxQH05Kk+wZIb34y7LJvWHvd7Qs4pB4uQIwPhKdOZuTNaSn4YpUyzmiEgVOLm5Mozh+rXTI7Cbz9rqoJc+PaFmp3lgwxw7MJ1uOaITiMte03jQMlhpJ8i4=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN0PR12MB5978.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(5023799004)(56012099006)(11063799006)(4143699003)(261009223027099003)(6133799003)(38070700021)(22082099003)(18002099003)(260925021311599003)(260925022911599003)(260925021911599003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?FVY5EQ7D4y8h2zKZp99PHXU3ijyIOjXuOgGjVO658jD4zomISyKZ8ItwPL7v?=
 =?us-ascii?Q?kJBadxIlRy7sZkp25I7Z+DIoDvancCk+XbB3vZRk/w4CK7PqXwIIY10eUjsC?=
 =?us-ascii?Q?1plHZJOHw3WDrY/izF0+rqRHtIubQW+V+E5bzVjeoxZebKB1V/iJM7KCjlZ1?=
 =?us-ascii?Q?eqVTEIK8Ksm6NCRlqKbp0T43tHKPEY3Zxv45ahGaWCFtSSPObC1pVcmkcsJO?=
 =?us-ascii?Q?Ag1UIWTk8lZTQGYMrFGGdnCkrTZEI0T95vF+nJunyd2DaXHhoxrBe3bQmcTb?=
 =?us-ascii?Q?TkPy4whYKG3u1rAdNdfHoiUc5dc6MXIUGqWTlcrOZ2Ox57l2QUKxudpqybQT?=
 =?us-ascii?Q?7o5aIknUvsnDkktWdML5UgNquFmVfsSapwnlnCZ4Y/r5z7ZRg0U2E11edDHD?=
 =?us-ascii?Q?awpeJTvhXos93+DZZhJxiVaZEFaka3e04q2ff6fu/35rBzYTPzDL2U9krHr6?=
 =?us-ascii?Q?k8X9G7+K0GrapcTgySOQsSkPI1Jo0GziioinrF/a3j2bk1kqRchoeTVAEW39?=
 =?us-ascii?Q?W3Z1G5TfDySoRSvJj1Gc8H5gYMNzDn+wzYlQcDGuribxZJgzXi3qt49yeRMj?=
 =?us-ascii?Q?sqKnyA/qr6oSHGsp71Iol7x4FQFAxukwT2px3PEyAwbFyMXwlfOBUsjjxplj?=
 =?us-ascii?Q?fp6zKC/fa1/UbyAYcapqOSOXpHgJjexpCm4sXHON/0QqPEjlEV1NbrLt+PQp?=
 =?us-ascii?Q?QcFNnHfWOSBKwXrbjbf2vJgoPhJQcA0oGZbwn7AiIm/jYbNNgzEo+zEwhbhW?=
 =?us-ascii?Q?sWMCI5dyr+fjUCdl/JnaRsmw8OWljkr2DBj+RLqL/7pVSzm4O9oW6xtbjtk7?=
 =?us-ascii?Q?fwWDdmF+rnIqz1IZcJCOBEJb7vXJttd/Q6xMz5a/2TxgVe0NNJ3R3lhM9hP4?=
 =?us-ascii?Q?LBOAOD4dS2ZQjn0SXOQ8qhm3+MqLmZIr8PpnU785E27UKZ3OtQbDA9Z8c9rM?=
 =?us-ascii?Q?pPYc1hShuZpoakga+ZmPTPlWsTGmJNe5jHP/YhjFAXuAdjoNHVSrYCjEkdAp?=
 =?us-ascii?Q?xFpuLQjuQDLaIh2sgesW9BQa4OGb5Skv3nqiSjniqlK/6Mucj9OoNp0IBVqO?=
 =?us-ascii?Q?FJyzVNP5hJTH+lU+tgLtXTn4kBmcPaCE0gi3tHy6xProNUXX92bdDaGneC5a?=
 =?us-ascii?Q?yXb2AMPjQgvoVmJYsvQDKE2TNVlLlf51EIdyK1mMRplbJg1j5+9EdAb3Itk/?=
 =?us-ascii?Q?fLlGzA7pnGgtvKuMXQ5prcwVNACd91+nuuaG/6Bm7eVaN2gup0ThLRsoBlIe?=
 =?us-ascii?Q?mi9NC8+pQSd9ArBO/0s0J15GS0qyV6Av1N4KQzZkwWfD4u9AxNDT8ino51qK?=
 =?us-ascii?Q?M8rwKKAjvRLV2MXXok8QqnTzantWeD5XwSf62zlg/Tn0A0qhepmVlz/IJD8M?=
 =?us-ascii?Q?MKjcUufDOD1lT5woVt0t37SOtIVn0ZGRtNbxRpcD0qwrcHhHrFc3Ep5gIhql?=
 =?us-ascii?Q?55dHdEs+q6b8vSaM0n1r2tYAcQ62bZ+MkXDHth3Kzj/thZagKG9fOoFRXDF/?=
 =?us-ascii?Q?1zUL81rKl29QQFRXlDA81wXl0YnDFAVY7DvfEB+QkfS0N+C2s1IrrROuzno3?=
 =?us-ascii?Q?xonkpbo+tduHrGwirhWj1Cbyn7K05meM5Ljejd+GJRY3mAJ/NITunu4sx9g5?=
 =?us-ascii?Q?ZG4jxAvKkj5ub3BB9wPcHxBdSTCUW1tHyo2s+/qH1xVjjZN1wLpRGKusU7dG?=
 =?us-ascii?Q?NgbNxmumgXaPZRH573jb/tAA6/V5R9Gjhu76AsiZ/NkreptG?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN0PR12MB5978.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2fefb468-775c-4dda-cf8a-08df5953d3ef
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Dec 2026 20:01:08.1950 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 5cIHPcF+AnwGHtl9g0JqLYpIkT5BuS69b6Owyf2mZ4gV84dzhrXinoFW1MS7jrxe
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BN7PPFFF39339DD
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AMD General

On Sun, 13 Dec 2026 13:28:36 +0000, sashiko-bot@kernel.org wrote:

> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] drm/amdgpu: NVE reset paths race with debugfs IB test and
>   sched wqueue

Same as on patch 6: the overlap with the debugfs IB test exists for every
per-queue reset, because amdgpu_job_timedout() does not take
reset_domain->sem; amdgpu_vcn_ring_reset() is the VCN equivalent.

> - [Medium] drm/amdgpu: nve_v0_5_ring_doorbell() may sleep under spinlock
>   in SR-IOV

Same as on patch 6: SR-IOV VF is not part of this series.

> --
>
> commit 6e4687d5b9a68795065b480899b6c44a6879f374
> Author: Ruijing Dong <ruijing.dong@amd.com>
>
> drm/amdgpu: wire NVE into IP discovery
>
> This commit registers the NVE hardware ID in IP discovery, counts NVE
> instances, and adds the NVE v0.5.0 or v0.5.1 IP block based on the discov=
ered
> IP version.
>
> > diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c b/drivers/gp=
u/drm/amd/amdgpu/amdgpu_discovery.c
> > index 495a4e966d229..8122716351f3d 100644
> > --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
> > +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
>
> [ ... ]
>
> > @@ -3486,6 +3500,30 @@ static int amdgpu_discovery_set_ualink_ip_blocks=
(struct amdgpu_device *adev)
> >     return 0;
> >  }
> >
> > +static int amdgpu_discovery_set_nve_ip_blocks(struct amdgpu_device *ad=
ev)
> > +{
> > +   u32 ver =3D amdgpu_ip_version(adev, NVE_HWIP, 0);
> > +
> > +   switch (ver) {
> > +   case IP_VERSION(0, 5, 0):
> > +           amdgpu_device_ip_block_add(adev, &nve_v0_5_0_ip_block);
> > +           break;
> > +   case IP_VERSION(0, 5, 1):
> > +           amdgpu_device_ip_block_add(adev, &nve_v0_5_1_ip_block);
> > +           break;
>
> [Severity: Medium]
> Can the NVE reset paths activated here race with amdgpu_debugfs_test_ib_s=
how()
> and corrupt shared ring state or issue MMIO doorbell writes while NVE is
> powered off?
>
> amdgpu_debugfs_test_ib_show() holds adev->reset_domain->sem across
> drm_sched_wqueue_stop(), amdgpu_ib_ring_tests(), and drm_sched_wqueue_sta=
rt(),
> but neither amdgpu_job_timedout() nor nve_v0_5_reset_instance() takes tha=
t
> lock.
>
> CPU0 (debugfs amdgpu_test_ib)      CPU1 (reset_domain->wq)
> down_write(&reset_domain->sem)
> amdgpu_ib_ring_tests()
>   amdgpu_nve_ring_begin_use()
>     atomic_inc(&submit_cnt[q])
>     !gated && queues_up
>                                    amdgpu_job_timedout()
>                                      nve_v0_5_reset_instance()
>                                        WRITE_ONCE(vinst->gated, true)
>                                        amdgpu_nve_pg_power_switch_off()
>                                        nve_v0_5_cold_init()
>   ring->ring[] / ring_ctx writes   <-- races with cold_init()
>   nve_v0_5_ring_set_wptr()
>     cur_state =3D=3D UNGATE
>     nve_v0_5_ring_doorbell()       <-- MMIO while NVE powered off
>
> Unlike amdgpu_nve_idle_release(), nve_v0_5_reset_instance() sets vinst->g=
ated
> without smp_mb(), does not drain vinst->submit_cnt[], and leaves
> vinst->cur_state at AMD_PG_STATE_UNGATE across power-off, so an in-flight
> direct IB test can race with nve_v0_5_cold_init() and ring the doorbell.
>
> nve_v0_5_reset_queue() similarly calls nve_reset_engine() before clearing
> BIT(q) in vinst->queues_up and never drains vinst->submit_cnt[q] before
> removing the queue and reinitializing ring_ctx.
>
> Both reset paths also clear vinst->gated or restore vinst->queues_up befo=
re
> amdgpu_fence_driver_force_completion() and nve_v0_5_validate_queue(), let=
ting
> concurrent direct IBs collide with validation or get force-completed.
>
> Without adev->reset_domain->sem, amdgpu_debugfs_test_ib_show() and NVE re=
set
> can also toggle the non-refcounted sched->pause_submit flag under each ot=
her,
> unparking schedulers mid-reset or while IB tests are still running.
>
> [Severity: Medium]
> Will registering the NVE v0.5 IP blocks without checking
> !amdgpu_sriov_vf(adev) cause nve_v0_5_ring_doorbell() to sleep under
> vinst->doorbell_lock on an SR-IOV VF?
>
> nve_v0_5_ring_doorbell() calls RREG32_SOC15_OFFSET() and WREG32_SOC15_OFF=
SET()
> while holding spin_lock_irqsave(&vinst->doorbell_lock, flags).  Once
> amdgpu_device_init() enters SR-IOV runtime and runs IB ring tests, those
> accessors pass acc_flags =3D 0 and route through KIQ or MES:
>
> nve_v0_5_ring_doorbell()
>   RREG32_SOC15_OFFSET() / WREG32_SOC15_OFFSET()
>     amdgpu_device_rreg() / amdgpu_device_wreg()
>       amdgpu_kiq_rreg() / amdgpu_kiq_wreg()
>         amdgpu_mes_rreg() / amdgpu_mes_wreg()
>           mutex_lock(&mes->mutex_hidden)
>
> The legacy KIQ path also calls might_sleep() and msleep(), so both paths
> trigger scheduling-while-atomic bugs or deadlock with IRQs disabled.
>
> Since all callers of nve_v0_5_ring_doorbell() run in process context, eit=
her
> converting vinst->doorbell_lock to a mutex or skipping NVE block registra=
tion
> when amdgpu_sriov_vf(adev) is true would avoid this.
>
> --
> Sashiko AI review * https://sashiko.dev/#/patchset/20261211183129.3936196=
-1-ruijing.dong@amd.com?part=3D7

Thanks,
Ruijing
