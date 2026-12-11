Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FF27606A31A
	for <amd-gfx@archiver.kernel.org>; Fri, 11 Dec 2026 16:03:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=b+YOEWXb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AB2571134FA;
	Fri, 11 Dec 2026 16:03:25 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012009.outbound.protection.outlook.com
 [40.107.200.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D0F6610E9D8
 for <amd-gfx@lists.freedesktop.org>; Fri, 11 Dec 2026 16:03:18 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sSlEHpK+7UZukMw4eOIMpzkpN22qxT59GM/9KtlI6qhZVSZl13duha6WzvbntERmPjIEQeKGS5IKSgu+EO2DdPzsSDj+xQV2Q2i8HsIQlFACtVn8tRxMlnDPzkzFHXmz1DU3xrDltJIwdQwRrCqzjAaoecnovwTB2nU1wHoU/3V/KFqljdJR48rnJzOHAfzCxhfvwrgyIa60T0ww9T7cAVMgzvE+va/7H2iakh9zW/6hehTPX1GIqZQUa1+lH2Q1iIaRfbziDpt7q9tyF9TJKzEA0UAPYWcoq9TNbXL4Y3Zs1OKtECzafBaWvSX/vcpWeZeueAzol0EGhZGe7lxdUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9w3zghNzzcEjeyHx3LzZVKCH2tHOCh2MdEQNVUyPASs=;
 b=w5HW7sHnjw+6HQ4dgDYY4DY3PtlTjxcoBfejqIqwVB/UAGn2/0RrKAzpwmYx1wvmPs7kq8i3Rn/p6f7hideh/3aSgdyeFie3Qeg2Fb6x3CeCliJSt/9eeKVccGYi4a4YaQuLuxviJQ51ZBSzTcNtrGj/BbFB87Tqa1jAIM2wjMQW8hVj5U1tPXvawwdSTUUnRDbdoMsKkOmmZ9wfoJJIwKbgn78i7FheIhNkqJv8x+6Rjm+ZD1sqK49k9rkopD4FgrfMSrHpBVhx3wSpA/NS+dY1k/7+RHSnC25pvd1fze2Pcv401EYP6f6BqFZCTXD3j57rKlLyIUBmHtkZBDBlEw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9w3zghNzzcEjeyHx3LzZVKCH2tHOCh2MdEQNVUyPASs=;
 b=b+YOEWXbJEpBc09dZXtOGhSXi1IkL6LpS/B77k0vdLdp1VG/nLRA6cWD0p+NLfCevDxkcSHflOGQPAWCOrJL/uEhutAJPTI+oZL4Rh+YYAWwKTYAXpDvTPyNP6xe+nDc4ai2didEyrhkmwcmn4vATkx59GglKNXmGBzr6yfhYK8=
Received: from MN0PR12MB5978.namprd12.prod.outlook.com (2603:10b6:208:37d::10)
 by PH7PR12MB6418.namprd12.prod.outlook.com (2603:10b6:510:1fe::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 16:02:57 +0000
Received: from MN0PR12MB5978.namprd12.prod.outlook.com
 ([fe80::df7d:bdcf:b449:407b]) by MN0PR12MB5978.namprd12.prod.outlook.com
 ([fe80::df7d:bdcf:b449:407b%7]) with mapi id 15.21.0688.011; Fri, 11 Dec 2026
 16:02:57 +0000
From: "Dong, Ruijing" <Ruijing.Dong@amd.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
Subject: RE: [PATCH v3 7/9] drm/amdgpu: wire NVE into IP discovery
Thread-Topic: [PATCH v3 7/9] drm/amdgpu: wire NVE into IP discovery
Thread-Index: AQHdiNvLAkW0Y7nSMkGds2HSBf9bKbdWq6+AgAFT4RQ=
Date: Fri, 11 Dec 2026 16:02:57 +0000
Message-ID: <MN0PR12MB59787F01AFF66A31C889D62995532@MN0PR12MB5978.namprd12.prod.outlook.com>
References: <20261210192156.2354487-1-ruijing.dong@amd.com>
 <20261210192156.2354487-8-ruijing.dong@amd.com>
 <sashiko-outbox-261948@kernel.org>
In-Reply-To: <sashiko-outbox-261948@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN0PR12MB5978:EE_|PH7PR12MB6418:EE_
x-ms-office365-filtering-correlation-id: b0f1a25e-2091-4e73-31c8-08df57a03944
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|18002099003|38070700021|22082099003|260925021311599003|261022075727099003|56012099006|260925022911599003|260925021911599003|10067099003|261026121527099003|261021123027099003|261026140227099003|261022105027099003|261021121427099003|261102123227099003|261028144727099003|261009223027099003|5023799004|11063799006|4143699003|6133799003|13003099007|8096899003|3023799007;
x-microsoft-antispam-message-info: zGvcMzi4FhNHLK+oz00phO9SYrQYgSwtkPmKpD94gLWPEkoDbMK7Yk5Ve3khmVj6nGmeQuE/OF7E3Gd82FqTS8hedMSBBaOhDvyDg7O+Xv3MEgSQQkveJhB10xjgmlEeufJ1HQJDcOUeDBCitDcALkFzQyrJ2fjiNJmaJ8HvXqOsZ4z2z8opx5VOS0xmVaAbWH8YwcIOrnfdNY5asATguWYKpY/4iUJBWoBFH0kqvfXoVKxCIoJ5D4EfAJlOt5sHCrWHyj0HUIU0Lzt80tobXUAonl4C3crumOB83MxjmbSpfcQKWZk6tzt7sdi/w/0cL0CaadTZorowh7qCNpdFesSv9b/oq2RfBk7sq0IxomnZGmIjIc39o94Z2Zg1tVoDm+ssEhI+VLpNagk+aX4UNkxwl7gjTT9Map3gBXcmZ2JqJVcHU91v4ARXBj0SyZeI9qoMg8/z48bZnIP3XdbjIw3qGvKerQOpjGyAxAxJtuKiyO2+GZ8+twKRx35M7x1OZqsgwTzOx0W0lRlGoYJercxBqink9Yf4DAsGG6NB20AW/AydQAj3fc9Rbw2Nm9vQZBhjUbqgXWV8HEV90Uhun0GHKGsoEH0O0Fj4zXc/cfm3+/HR/DcnZScdMzwls51DN9PTslZYGwq4d/8DalhzFrpEGpamVQTaf+nrfsSI/KI=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN0PR12MB5978.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(38070700021)(22082099003)(260925021311599003)(261022075727099003)(56012099006)(260925022911599003)(260925021911599003)(10067099003)(261026121527099003)(261021123027099003)(261026140227099003)(261022105027099003)(261021121427099003)(261102123227099003)(261028144727099003)(261009223027099003)(5023799004)(11063799006)(4143699003)(6133799003)(13003099007)(8096899003)(3023799007);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?WWoNL16/gVi2O2/MHMm5bquPj0qINKPUdsoO/P1i0EmmFSkpAoHK//0biZPY?=
 =?us-ascii?Q?IWIRQ3f/s6pwrkpcFxGSEFhtniXMLXSQRROqFO4dyxaBv1rFkZdHAlBbTCxt?=
 =?us-ascii?Q?9AUTgAc8eh1pAcw/Dp5cKw4sfXmeZKygkJUFzN3XpDeSf7TEZR7gWX9rb1PA?=
 =?us-ascii?Q?kSUWR5U6caaYW7zmvyXM1nGXH0YsL8Lia/4cm3vUsQsri+1v4PJhmNmQmlxT?=
 =?us-ascii?Q?NxMCJIgk/kXpPPxSRv+C76s7Ii8W6rF2goRlDyNIpETi9m6fyfIN14I8LnFL?=
 =?us-ascii?Q?IbcvXW01OBzYZIucypgvTDbL7fPTAfAMMO/4wCU4ouFZiuVQqGbHS4N/kK+6?=
 =?us-ascii?Q?P5cOyGblXgYMFdru7P0jW6l10qpVLkRFHuYA7VHqm+XlLwb8fg2komD+ySxE?=
 =?us-ascii?Q?yhiGKAdimK3f1FRAaaHzg8TPSeTpGSUEDhe8Z7dZb0+8iHdLwEIDm5JOf2H8?=
 =?us-ascii?Q?PZ5ce0i2rCc4KQVCDZdlEJJJvGwcGMG26/kOEzSOSSpaWft2pqTwF7Zq7kmw?=
 =?us-ascii?Q?r7QMSXAyk10cif9DXZOcTQzsL3xowlpD6QQ3vvXUPWEVUZY7xoCDRkqAWkc4?=
 =?us-ascii?Q?9vTjnMJm4+GELCXJW5VWOS3215l5QZbIch+69Zm2bMot2qTcx+phH99yazOo?=
 =?us-ascii?Q?kZis/BZGEQkIyVNLr8jkh6MN2QngTWN4Cg0g5RD+4utGVGftHD7R3vM+a2hV?=
 =?us-ascii?Q?KIGvrgKY0qzI4aPPZou6ikhZE5mRXRv4jHHaWr0g5GeNvEo9bsraod5+l3w1?=
 =?us-ascii?Q?QQzyT1lQvo1gN1Nl3PJtkrNlmbgnM9p2eMZSGRI3ypm9BMcxuVSd4F9hKmIQ?=
 =?us-ascii?Q?uk9BXrUCwhjJSp7ep3YNGk8ANUJ5phgzbVnEeyo+Y2L6iWI8oweoJw3s420p?=
 =?us-ascii?Q?x6rmXm2QNR3XSVWS1Rqk7UeL6Njph5IGJ9P9QnXPe5gryErkeCHVktc2pwk+?=
 =?us-ascii?Q?y69CBZNlN3t2onL3zef5TZ5x/FIL9TOjJkRD4i+S/FTcZXbtgXWC0pM+yrD9?=
 =?us-ascii?Q?afiGHoK7YlQVk81z6xcb/hiVlK+bMtZ2fjlXIwdPwS7eVZP9Ws1Nz5xX6kdr?=
 =?us-ascii?Q?zwz7o2SQldKnoWk5IWcQJT46vNY5ql8c4M5v2F9tlI2IR3Ovisf0HcXDwciE?=
 =?us-ascii?Q?B6dOiQyGJsCOrJ5rg9kibgWKgbauuVpj3mVtcqZSp0NcJny5FIk6y6Ewioib?=
 =?us-ascii?Q?urUK48+Gf3IhhrGINEd9xSorKgU07bn+UzwNp2oJv8h4wuv77HvySKSzvjaX?=
 =?us-ascii?Q?iSILgIMjeZaWgO/FHwVgTAbdjrr+dY30iJx7Qo1/SnCty0hwLHWJKLyXwf/F?=
 =?us-ascii?Q?XQy/3EQGY7VN5uo1y/EqQSfFnN3cwzU6YPuZFpH8p85yXiX3OhLfmm1+jiRk?=
 =?us-ascii?Q?V9FrnLJBaVxKghOwMcGQtNsn0nfyJPJ/tu/iWp8c09UduSH4+THgX+dV97Ih?=
 =?us-ascii?Q?rKRIX/KxBr0ekjjDE3A/rtlN/DjMLD9nTMsg0sJ66AI+vMCtiXCqMvcgQ3wJ?=
 =?us-ascii?Q?XocMtjnwvLxJJiv4D2lcX4z1/ac7Rb5K1Sn+4SfJVrI3ECUcWUULvwKMmqGb?=
 =?us-ascii?Q?w77V6YSwHmGbqi8dbYCQupYIYlz3s7rapvp/mc36EJz+AVTa7RmjM7Rzj6up?=
 =?us-ascii?Q?kdt/Zxg8quk5hD+UVFJypJvE/Si7l8EM1ROSAw/0wAquRRsEqpPSc+gj80Vf?=
 =?us-ascii?Q?yNRRqfmDFRuX8O6q/aHeblaZJndNe5ZdP4/G/1pKmu3Faw9J?=
Content-Type: multipart/alternative;
 boundary="_000_MN0PR12MB59787F01AFF66A31C889D62995532MN0PR12MB5978namp_"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN0PR12MB5978.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b0f1a25e-2091-4e73-31c8-08df57a03944
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 16:02:57.6818 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: wQ9E6FUAqGVru+F4ZbHuAAzh9ou4S0sAJMORBwKPCtPZ+fZFCO+82S7dFwCz/Xdw
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6418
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--_000_MN0PR12MB59787F01AFF66A31C889D62995532MN0PR12MB5978namp_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Thanks for the review. Replies below.

> - [High] drm/amdgpu: missing HDP flush for VRAM-backed NVE context BO

Same as on patch 6, as a correction to my earlier answer: will be fixed
in v4 with an HDP flush after the CPU writes to the context BO and before
the CMDQ_WPTR and doorbell writes.

> - [Medium] drm/amdgpu: leak BOs, rings, and firmware on nve_v0_5_sw_init(=
) error

Same as on patch 6: will be fixed in v4; nve_v0_5_sw_init() will undo
what it set up when it fails.

> - [Medium] drm/amdgpu: leak adev->nve.fw if probe fails before nve_v0_5_s=
w_init()

Same as on patch 4: will be fixed in v4; a new early_fini will release
the firmware when sw_init did not run.

> - [Medium] drm/amdgpu: NVE reset paths race with direct IB tests and sche=
d wqueue

Same as on patch 6: the overlap with the debugfs and delayed-init IB tests
exists for every per-queue reset, because amdgpu_job_timedout() does not
take reset_domain->sem; amdgpu_vcn_ring_reset() is the VCN equivalent.

> - [Medium] drm/amdgpu: stale NVE pg.slices mask across non-S0ix resume

Same as on patch 6: will be fixed in v4.

> - [Medium] drm/amdgpu: nve_v0_5_ring_doorbell() may sleep under spinlock =
in SR-IOV

Same as on patch 6: SR-IOV VF is not part of this series.

Thanks,
Ruijing
________________________________
From: sashiko-bot@kernel.org <sashiko-bot@kernel.org>
Sent: Thursday, 10 December 2026 19:43:17
To: Dong, Ruijing <Ruijing.Dong@amd.com>; amd-gfx@lists.freedesktop.org <am=
d-gfx@lists.freedesktop.org>
Subject: Re: [PATCH v3 7/9] drm/amdgpu: wire NVE into IP discovery

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] drm/amdgpu: missing HDP flush for VRAM-backed NVE context BO
- [Medium] drm/amdgpu: leak BOs, rings, and firmware on
  nve_v0_5_sw_init() error
- [Medium] drm/amdgpu: leak adev->nve.fw if probe fails before
  nve_v0_5_sw_init()
- [Medium] drm/amdgpu: NVE reset paths race with direct IB tests and
  sched wqueue
- [Medium] drm/amdgpu: stale NVE pg.slices mask across non-S0ix resume
- [Medium] drm/amdgpu: nve_v0_5_ring_doorbell() may sleep under spinlock
  in SR-IOV
--

commit 74848aebe89998407234a7834177671fd4b44cc0
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: wire NVE into IP discovery

This commit maps NVE_HWID in IP discovery, counts NVE instances during
register base initialization, and registers the NVE v0.5.0 and v0.5.1 IP
blocks when detected.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c b/drivers/gpu/=
drm/amd/amdgpu/amdgpu_discovery.c
> index 495a4e966d229..8122716351f3d 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c

[ ... ]

> @@ -3486,6 +3500,30 @@ static int amdgpu_discovery_set_ualink_ip_blocks(s=
truct amdgpu_device *adev)
>        return 0;
>  }
>
> +static int amdgpu_discovery_set_nve_ip_blocks(struct amdgpu_device *adev=
)
> +{
> +     u32 ver =3D amdgpu_ip_version(adev, NVE_HWIP, 0);
> +
> +     switch (ver) {
> +     case IP_VERSION(0, 5, 0):
> +             amdgpu_device_ip_block_add(adev, &nve_v0_5_0_ip_block);
> +             break;
> +     case IP_VERSION(0, 5, 1):
> +             amdgpu_device_ip_block_add(adev, &nve_v0_5_1_ip_block);
> +             break;

[Severity: High]
Does wiring in NVE v0.5 miss an HDP flush after CPU writes to the
VRAM-backed context.vcpu_bo?

amdgpu_nve_sw_init() allocates context.vcpu_bo with
AMDGPU_GEM_DOMAIN_VRAM | AMDGPU_GEM_DOMAIN_GTT, placing the scheduler
command ring, completion fence, and per-queue ring_ctx in VRAM behind
HDP on discrete GPUs and passthrough APUs.  nve_submit_cmd() writes
scheduler commands into context.vcpu_bo and immediately writes
mmNVE_SCHED_CMDQ_WPTR, and nve_v0_5_ring_set_wptr() writes ring_ctx->wptr
and immediately rings mmNVE_SCHED_DOORBELL_SET without mb() and
amdgpu_device_flush_hdp(adev, NULL).

nve_init_cmd_queue() and nve_v0_5_reset_queue() have the same gap.
Without an HDP flush (or allocating context.vcpu_bo in GTT), NVE firmware
can read stale command descriptors or ring_ctx->wptr values, causing
init/reset failures or timed-out media jobs.

[Severity: Medium]
Can nve_v0_5_sw_init() leak pinned kernel BOs, initialized rings, and
adev->nve.fw on an error path?

For each instance, nve_v0_5_sw_init() calls amdgpu_nve_sw_init() (which
allocates context.vcpu_bo, post_load_mem.vcpu_bo, and optional fw_log
bounce buffers) and then loops over active queues calling
amdgpu_ring_init().  If amdgpu_ring_init() fails, or amdgpu_nve_sw_init()
fails on a later instance, nve_v0_5_sw_init() returns immediately without
unwinding earlier rings, instances, or amdgpu_nve_pg_fini().

Because amdgpu_device_ip_init() only sets status.sw after sw_init()
returns 0, amdgpu_device_ip_fini() skips nve_v0_5_sw_fini() during
teardown, leaving pinned kernel BOs alive when GMC tears down TTM.

[Severity: Medium]
Can nve_v0_5_reset_instance() and nve_v0_5_reset_queue() race with direct
IB tests and scheduler parking in amdgpu_debugfs_test_ib_show()?

amdgpu_debugfs_test_ib_show() holds adev->reset_domain->sem while parking
schedulers and running amdgpu_ib_ring_tests(), whereas
amdgpu_job_timedout() -> amdgpu_nve_ring_reset() does not take
reset_domain->sem.  nve_v0_5_reset_instance() sets vinst->gated without
smp_mb(), without draining vinst->submit_cnt[], and without updating
vinst->cur_state to AMD_PG_STATE_GATE before powering off NVE and running
nve_v0_5_cold_init():

CPU0 (amdgpu_job_timedout)          CPU1 (amdgpu_debugfs_test_ib_show)
                                    down_write_killable(&reset_domain->sem)
                                    amdgpu_ib_ring_tests()
                                      amdgpu_nve_ring_begin_use()
                                        atomic_inc(&vinst->submit_cnt[q])
                                        /* !gated && queues_up */
nve_v0_5_reset_instance()
  WRITE_ONCE(vinst->gated, true)
  amdgpu_nve_pg_power_switch_off()
  nve_v0_5_cold_init()              nve_v0_5_ring_set_wptr()
    /* zeroes context BO */           /* cur_state is still UNGATE */
                                      nve_v0_5_ring_doorbell() <-- NVE off

This lets an in-flight direct IB corrupt the ring or context BO during
cold_init() and ring the MMIO doorbell while NVE is powered off.

nve_v0_5_reset_instance() also clears vinst->gated before
amdgpu_fence_driver_force_completion() and nve_v0_5_validate_queue(),
allowing concurrent direct IB tests to write the ring during validation
or have newly emitted fences force-completed.  nve_v0_5_reset_queue()
similarly resets the queue and reinitializes ring_ctx without holding
reset_domain->sem or draining submit_cnt[q].  Finally, because
drm_sched_wqueue_stop() and drm_sched_wqueue_start() are not refcounted,
either path can unpark NVE schedulers while the other is mid-reset or
running IB tests.

[Severity: Medium]
Can adev->nve.pg.slices stay stale across a non-S0ix resume and prevent
NVE slices from powering back on?

If adev->nve.set_power() fails during GPU reset or S3/S4 suspend,
amdgpu_nve_pg_power_switch_off() restores the non-zero pg->slices mask,
and nve_v0_5_suspend() logs a warning and returns 0 so reset or suspend
can continue.  After ASIC reset or power-down, smu_resume() resets
smu->nve_slices.on to 0 when !adev->in_s0ix, but nve_v0_5_resume() never
clears adev->nve.pg.slices.

When nve_v0_5_hw_init() calls amdgpu_nve_pg_power_switch_on(),
slices & ~pg->slices evaluates to 0 and skips powering on NVE, leaving
the slices powered off when nve_v0_5_start_boot_sequence() accesses NVE
registers and invokes nve_psp_post_load().

[Severity: Medium]
Can nve_v0_5_ring_doorbell() sleep while holding vinst->doorbell_lock on
an SR-IOV VF?

amdgpu_discovery_set_nve_ip_blocks() registers NVE v0.5 unconditionally
without excluding SR-IOV VFs.  Under amdgpu_sriov_runtime(adev),
nve_v0_5_ring_doorbell() calls RREG32_SOC15_OFFSET() and
WREG32_SOC15_OFFSET() without AMDGPU_REGS_NO_KIQ while holding
spin_lock_irqsave(&vinst->doorbell_lock, flags):

  nve_v0_5_ring_doorbell() -> amdgpu_device_rreg()/wreg() ->
  amdgpu_kiq_rreg()/wreg() -> amdgpu_mes_rreg()/wreg() ->
  mutex_lock(&mes->mutex_hidden)

The legacy non-MES KIQ path also calls might_sleep() and msleep().  This
triggers sleeping-in-atomic bugs or deadlocks with IRQs disabled on every
NVE submission in SR-IOV runtime; since callers already run in process
context, using a mutex for doorbell_lock (or skipping NVE v0.5 on SR-IOV
VFs if unsupported) avoids the issue.

[ ... ]

> @@ -4162,6 +4200,11 @@ int amdgpu_discovery_set_ip_blocks(struct amdgpu_d=
evice *adev)
>        r =3D amdgpu_discovery_set_ualink_ip_blocks(adev);
>        if (r)
>                return r;
> +
> +     r =3D amdgpu_discovery_set_nve_ip_blocks(adev);
> +     if (r)
> +             return r;
> +
>        return 0;
>  }

[Severity: Medium]
Does registering the NVE IP block leak adev->nve.fw if probe fails before
nve_v0_5_sw_init() succeeds?

nve_v0_5_early_init() loads adev->nve.fw via amdgpu_ucode_request()
(non-devm request_firmware()), and the only release call is in
amdgpu_nve_sw_fini().  Because NVE is registered last in adev->ip_blocks[],
if any earlier IP block fails early_init() or sw_init(), or any probe step
before nve_v0_5_sw_init() fails, status.sw remains false.

nve_v0_5_ip_funcs defines no early_fini callback and
amdgpu_device_ip_fini() skips sw_fini() when status.sw is false, so
adev->nve.fw is never released.

--
Sashiko AI review * https://sashiko.dev/#/patchset/20261210192156.2354487-1=
-ruijing.dong@amd.com?part=3D7

--_000_MN0PR12MB59787F01AFF66A31C889D62995532MN0PR12MB5978namp_
Content-Type: text/html; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

<html xmlns:v=3D"urn:schemas-microsoft-com:vml" xmlns:o=3D"urn:schemas-micr=
osoft-com:office:office" xmlns:w=3D"urn:schemas-microsoft-com:office:word" =
xmlns:m=3D"http://schemas.microsoft.com/office/2004/12/omml" xmlns=3D"http:=
//www.w3.org/TR/REC-html40">
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Dus-ascii"=
>
<meta name=3D"Generator" content=3D"Microsoft Word 15 (filtered medium)">
<!--[if !mso]><style>v\:* {behavior:url(#default#VML);}
o\:* {behavior:url(#default#VML);}
w\:* {behavior:url(#default#VML);}
.shape {behavior:url(#default#VML);}
</style><![endif]--><style><!--
/* Font Definitions */
@font-face
	{font-family:"Cambria Math";
	panose-1:2 4 5 3 5 4 6 3 2 4;}
@font-face
	{font-family:Calibri;
	panose-1:2 15 5 2 2 2 4 3 2 4;}
@font-face
	{font-family:Aptos;}
/* Style Definitions */
p.MsoNormal, li.MsoNormal, div.MsoNormal
	{margin:0in;
	font-size:12.0pt;
	font-family:"Aptos",sans-serif;}
a:link, span.MsoHyperlink
	{mso-style-priority:99;
	color:blue;
	text-decoration:underline;}
span.EmailStyle19
	{mso-style-type:personal-compose;
	font-family:"Times New Roman",serif;}
.MsoChpDefault
	{mso-style-type:export-only;
	font-size:10.0pt;
	mso-ligatures:none;}
@page WordSection1
	{size:8.5in 11.0in;
	margin:1.0in 1.0in 1.0in 1.0in;}
div.WordSection1
	{page:WordSection1;}
--></style><!--[if gte mso 9]><xml>
<o:shapedefaults v:ext=3D"edit" spidmax=3D"1026" />
</xml><![endif]--><!--[if gte mso 9]><xml>
<o:shapelayout v:ext=3D"edit">
<o:idmap v:ext=3D"edit" data=3D"1" />
</o:shapelayout></xml><![endif]-->
</head>
<body lang=3D"EN-US" link=3D"blue" vlink=3D"purple" style=3D"word-wrap:brea=
k-word">
<div class=3D"WordSection1">
<p class=3D"MsoNormal">Thanks for the review. Replies below.<br>
<br>
&gt; - [High] drm/amdgpu: missing HDP flush for VRAM-backed NVE context BO<=
br>
<br>
Same as on patch 6, as a correction to my earlier answer: will be fixed<br>
in v4 with an HDP flush after the CPU writes to the context BO and before<b=
r>
the CMDQ_WPTR and doorbell writes.<br>
<br>
&gt; - [Medium] drm/amdgpu: leak BOs, rings, and firmware on nve_v0_5_sw_in=
it() error<br>
<br>
Same as on patch 6: will be fixed in v4; nve_v0_5_sw_init() will undo<br>
what it set up when it fails.<br>
<br>
&gt; - [Medium] drm/amdgpu: leak adev-&gt;nve.fw if probe fails before nve_=
v0_5_sw_init()<br>
<br>
Same as on patch 4: will be fixed in v4; a new early_fini will release<br>
the firmware when sw_init did not run.<br>
<br>
&gt; - [Medium] drm/amdgpu: NVE reset paths race with direct IB tests and s=
ched wqueue<br>
<br>
Same as on patch 6: the overlap with the debugfs and delayed-init IB tests<=
br>
exists for every per-queue reset, because amdgpu_job_timedout() does not<br=
>
take reset_domain-&gt;sem; amdgpu_vcn_ring_reset() is the VCN equivalent.<b=
r>
<br>
&gt; - [Medium] drm/amdgpu: stale NVE pg.slices mask across non-S0ix resume=
<br>
<br>
Same as on patch 6: will be fixed in v4.<br>
<br>
&gt; - [Medium] drm/amdgpu: nve_v0_5_ring_doorbell() may sleep under spinlo=
ck in SR-IOV<br>
<br>
Same as on patch 6: SR-IOV VF is not part of this series.<br>
<br>
Thanks,<br>
Ruijing<o:p></o:p></p>
<div class=3D"MsoNormal" align=3D"center" style=3D"text-align:center">
<hr size=3D"2" width=3D"98%" align=3D"center">
</div>
<div id=3D"x_divRplyFwdMsg">
<p class=3D"MsoNormal"><b><span style=3D"font-size:11.0pt;font-family:&quot=
;Calibri&quot;,sans-serif;color:black">From:</span></b><span style=3D"font-=
size:11.0pt;font-family:&quot;Calibri&quot;,sans-serif;color:black"> sashik=
o-bot@kernel.org &lt;sashiko-bot@kernel.org&gt;<br>
<b>Sent:</b> Thursday, 10 December 2026 19:43:17<br>
<b>To:</b> Dong, Ruijing &lt;Ruijing.Dong@amd.com&gt;; amd-gfx@lists.freede=
sktop.org &lt;amd-gfx@lists.freedesktop.org&gt;<br>
<b>Subject:</b> Re: [PATCH v3 7/9] drm/amdgpu: wire NVE into IP discovery</=
span><o:p></o:p></p>
<p class=3D"MsoNormal">&nbsp;<o:p></o:p></p>
</div>
<p class=3D"MsoNormal"><span style=3D"font-size:11.0pt">Thank you for your =
contribution! Sashiko AI review found 6 potential<br>
issues to consider:<br>
- [High] drm/amdgpu: missing HDP flush for VRAM-backed NVE context BO<br>
- [Medium] drm/amdgpu: leak BOs, rings, and firmware on<br>
&nbsp; nve_v0_5_sw_init() error<br>
- [Medium] drm/amdgpu: leak adev-&gt;nve.fw if probe fails before<br>
&nbsp; nve_v0_5_sw_init()<br>
- [Medium] drm/amdgpu: NVE reset paths race with direct IB tests and<br>
&nbsp; sched wqueue<br>
- [Medium] drm/amdgpu: stale NVE pg.slices mask across non-S0ix resume<br>
- [Medium] drm/amdgpu: nve_v0_5_ring_doorbell() may sleep under spinlock<br=
>
&nbsp; in SR-IOV<br>
--<br>
<br>
commit 74848aebe89998407234a7834177671fd4b44cc0<br>
Author: Ruijing Dong &lt;ruijing.dong@amd.com&gt;<br>
<br>
drm/amdgpu: wire NVE into IP discovery<br>
<br>
This commit maps NVE_HWID in IP discovery, counts NVE instances during<br>
register base initialization, and registers the NVE v0.5.0 and v0.5.1 IP<br=
>
blocks when detected.<br>
<br>
&gt; diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c b/drivers/g=
pu/drm/amd/amdgpu/amdgpu_discovery.c<br>
&gt; index 495a4e966d229..8122716351f3d 100644<br>
&gt; --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c<br>
&gt; +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c<br>
<br>
[ ... ]<br>
<br>
&gt; @@ -3486,6 +3500,30 @@ static int amdgpu_discovery_set_ualink_ip_block=
s(struct amdgpu_device *adev)<br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; return 0;<br>
&gt;&nbsp; }<br>
&gt;&nbsp; <br>
&gt; +static int amdgpu_discovery_set_nve_ip_blocks(struct amdgpu_device *a=
dev)<br>
&gt; +{<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; u32 ver =3D amdgpu_ip_version(adev, NVE_HWIP=
, 0);<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; switch (ver) {<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; case IP_VERSION(0, 5, 0):<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; amdgpu_device_ip_block_add(adev, &amp;nve_v0_5_0_ip_block);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; break;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; case IP_VERSION(0, 5, 1):<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; amdgpu_device_ip_block_add(adev, &amp;nve_v0_5_1_ip_block);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; break;<br>
<br>
[Severity: High]<br>
Does wiring in NVE v0.5 miss an HDP flush after CPU writes to the<br>
VRAM-backed context.vcpu_bo?<br>
<br>
amdgpu_nve_sw_init() allocates context.vcpu_bo with<br>
AMDGPU_GEM_DOMAIN_VRAM | AMDGPU_GEM_DOMAIN_GTT, placing the scheduler<br>
command ring, completion fence, and per-queue ring_ctx in VRAM behind<br>
HDP on discrete GPUs and passthrough APUs.&nbsp; nve_submit_cmd() writes<br=
>
scheduler commands into context.vcpu_bo and immediately writes<br>
mmNVE_SCHED_CMDQ_WPTR, and nve_v0_5_ring_set_wptr() writes ring_ctx-&gt;wpt=
r<br>
and immediately rings mmNVE_SCHED_DOORBELL_SET without mb() and<br>
amdgpu_device_flush_hdp(adev, NULL).<br>
<br>
nve_init_cmd_queue() and nve_v0_5_reset_queue() have the same gap.<br>
Without an HDP flush (or allocating context.vcpu_bo in GTT), NVE firmware<b=
r>
can read stale command descriptors or ring_ctx-&gt;wptr values, causing<br>
init/reset failures or timed-out media jobs.<br>
<br>
[Severity: Medium]<br>
Can nve_v0_5_sw_init() leak pinned kernel BOs, initialized rings, and<br>
adev-&gt;nve.fw on an error path?<br>
<br>
For each instance, nve_v0_5_sw_init() calls amdgpu_nve_sw_init() (which<br>
allocates context.vcpu_bo, post_load_mem.vcpu_bo, and optional fw_log<br>
bounce buffers) and then loops over active queues calling<br>
amdgpu_ring_init().&nbsp; If amdgpu_ring_init() fails, or amdgpu_nve_sw_ini=
t()<br>
fails on a later instance, nve_v0_5_sw_init() returns immediately without<b=
r>
unwinding earlier rings, instances, or amdgpu_nve_pg_fini().<br>
<br>
Because amdgpu_device_ip_init() only sets status.sw after sw_init()<br>
returns 0, amdgpu_device_ip_fini() skips nve_v0_5_sw_fini() during<br>
teardown, leaving pinned kernel BOs alive when GMC tears down TTM.<br>
<br>
[Severity: Medium]<br>
Can nve_v0_5_reset_instance() and nve_v0_5_reset_queue() race with direct<b=
r>
IB tests and scheduler parking in amdgpu_debugfs_test_ib_show()?<br>
<br>
amdgpu_debugfs_test_ib_show() holds adev-&gt;reset_domain-&gt;sem while par=
king<br>
schedulers and running amdgpu_ib_ring_tests(), whereas<br>
amdgpu_job_timedout() -&gt; amdgpu_nve_ring_reset() does not take<br>
reset_domain-&gt;sem.&nbsp; nve_v0_5_reset_instance() sets vinst-&gt;gated =
without<br>
smp_mb(), without draining vinst-&gt;submit_cnt[], and without updating<br>
vinst-&gt;cur_state to AMD_PG_STATE_GATE before powering off NVE and runnin=
g<br>
nve_v0_5_cold_init():<br>
<br>
CPU0 (amdgpu_job_timedout)&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&=
nbsp; CPU1 (amdgpu_debugfs_test_ib_show)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; down_write_kil=
lable(&amp;reset_domain-&gt;sem)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; amdgpu_ib_ring=
_tests()<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; am=
dgpu_nve_ring_begin_use()<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp; atomic_inc(&amp;vinst-&gt;submit_cnt[q])<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp; /* !gated &amp;&amp; queues_up */<br>
nve_v0_5_reset_instance()<br>
&nbsp; WRITE_ONCE(vinst-&gt;gated, true)<br>
&nbsp; amdgpu_nve_pg_power_switch_off()<br>
&nbsp; nve_v0_5_cold_init()&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; nve_v0_5_ring_set_wptr()<br>
&nbsp;&nbsp;&nbsp; /* zeroes context BO */&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp; /* cur_state is still UNGATE */<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; nv=
e_v0_5_ring_doorbell() &lt;-- NVE off<br>
<br>
This lets an in-flight direct IB corrupt the ring or context BO during<br>
cold_init() and ring the MMIO doorbell while NVE is powered off.<br>
<br>
nve_v0_5_reset_instance() also clears vinst-&gt;gated before<br>
amdgpu_fence_driver_force_completion() and nve_v0_5_validate_queue(),<br>
allowing concurrent direct IB tests to write the ring during validation<br>
or have newly emitted fences force-completed.&nbsp; nve_v0_5_reset_queue()<=
br>
similarly resets the queue and reinitializes ring_ctx without holding<br>
reset_domain-&gt;sem or draining submit_cnt[q].&nbsp; Finally, because<br>
drm_sched_wqueue_stop() and drm_sched_wqueue_start() are not refcounted,<br=
>
either path can unpark NVE schedulers while the other is mid-reset or<br>
running IB tests.<br>
<br>
[Severity: Medium]<br>
Can adev-&gt;nve.pg.slices stay stale across a non-S0ix resume and prevent<=
br>
NVE slices from powering back on?<br>
<br>
If adev-&gt;nve.set_power() fails during GPU reset or S3/S4 suspend,<br>
amdgpu_nve_pg_power_switch_off() restores the non-zero pg-&gt;slices mask,<=
br>
and nve_v0_5_suspend() logs a warning and returns 0 so reset or suspend<br>
can continue.&nbsp; After ASIC reset or power-down, smu_resume() resets<br>
smu-&gt;nve_slices.on to 0 when !adev-&gt;in_s0ix, but nve_v0_5_resume() ne=
ver<br>
clears adev-&gt;nve.pg.slices.<br>
<br>
When nve_v0_5_hw_init() calls amdgpu_nve_pg_power_switch_on(),<br>
slices &amp; ~pg-&gt;slices evaluates to 0 and skips powering on NVE, leavi=
ng<br>
the slices powered off when nve_v0_5_start_boot_sequence() accesses NVE<br>
registers and invokes nve_psp_post_load().<br>
<br>
[Severity: Medium]<br>
Can nve_v0_5_ring_doorbell() sleep while holding vinst-&gt;doorbell_lock on=
<br>
an SR-IOV VF?<br>
<br>
amdgpu_discovery_set_nve_ip_blocks() registers NVE v0.5 unconditionally<br>
without excluding SR-IOV VFs.&nbsp; Under amdgpu_sriov_runtime(adev),<br>
nve_v0_5_ring_doorbell() calls RREG32_SOC15_OFFSET() and<br>
WREG32_SOC15_OFFSET() without AMDGPU_REGS_NO_KIQ while holding<br>
spin_lock_irqsave(&amp;vinst-&gt;doorbell_lock, flags):<br>
<br>
&nbsp; nve_v0_5_ring_doorbell() -&gt; amdgpu_device_rreg()/wreg() -&gt;<br>
&nbsp; amdgpu_kiq_rreg()/wreg() -&gt; amdgpu_mes_rreg()/wreg() -&gt;<br>
&nbsp; mutex_lock(&amp;mes-&gt;mutex_hidden)<br>
<br>
The legacy non-MES KIQ path also calls might_sleep() and msleep().&nbsp; Th=
is<br>
triggers sleeping-in-atomic bugs or deadlocks with IRQs disabled on every<b=
r>
NVE submission in SR-IOV runtime; since callers already run in process<br>
context, using a mutex for doorbell_lock (or skipping NVE v0.5 on SR-IOV<br=
>
VFs if unsupported) avoids the issue.<br>
<br>
[ ... ]<br>
<br>
&gt; @@ -4162,6 +4200,11 @@ int amdgpu_discovery_set_ip_blocks(struct amdgp=
u_device *adev)<br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; r =3D amdgpu_discovery_set_u=
alink_ip_blocks(adev);<br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; if (r)<br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp; return r;<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; r =3D amdgpu_discovery_set_nve_ip_blocks(ade=
v);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; if (r)<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; return r;<br>
&gt; +<br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; return 0;<br>
&gt;&nbsp; }<br>
<br>
[Severity: Medium]<br>
Does registering the NVE IP block leak adev-&gt;nve.fw if probe fails befor=
e<br>
nve_v0_5_sw_init() succeeds?<br>
<br>
nve_v0_5_early_init() loads adev-&gt;nve.fw via amdgpu_ucode_request()<br>
(non-devm request_firmware()), and the only release call is in<br>
amdgpu_nve_sw_fini().&nbsp; Because NVE is registered last in adev-&gt;ip_b=
locks[],<br>
if any earlier IP block fails early_init() or sw_init(), or any probe step<=
br>
before nve_v0_5_sw_init() fails, status.sw remains false.<br>
<br>
nve_v0_5_ip_funcs defines no early_fini callback and<br>
amdgpu_device_ip_fini() skips sw_fini() when status.sw is false, so<br>
adev-&gt;nve.fw is never released.<br>
<br>
-- <br>
Sashiko AI review &middot; <a href=3D"https://sashiko.dev/#/patchset/202612=
10192156.2354487-1-ruijing.dong@amd.com?part=3D7">
https://sashiko.dev/#/patchset/20261210192156.2354487-1-ruijing.dong@amd.co=
m?part=3D7</a><o:p></o:p></span></p>
</div>
</body>
</html>

--_000_MN0PR12MB59787F01AFF66A31C889D62995532MN0PR12MB5978namp_--
