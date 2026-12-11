Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09EA1606A31A
	for <amd-gfx@archiver.kernel.org>; Fri, 11 Dec 2026 16:03:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=3FknY9oR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9EED610EE17;
	Fri, 11 Dec 2026 16:03:09 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012009.outbound.protection.outlook.com
 [40.107.200.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C668710E9D8
 for <amd-gfx@lists.freedesktop.org>; Fri, 11 Dec 2026 16:03:02 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZAVR2znmhTTJWALlkbL+6+7JHGRNZWg91T3aV5aYfMw9hUxeR0YJDfhzsK54/r0974OBeG6cLLLTF76CxhbDq5jt7UpCwH7LsK/T7NEnygfUio1Qe5OYkxNwz+8wiLX+fhD0eKsTJo//1YzRsPp2RUw6WgJB9SYAVFr6gsQmgkWMDNfkBSeErklQlfQB3XNXNh33PMaPMu7gQ6H7F4W7axCcc8eOwiu1fWtCy5edwgYmJ8Uw81GgQ4t5m8H4wJQMAWWyNNZ7Fj+Yr0wJaElAmqrVAUtIjp92cDwvgG50n7j99F2ua0a6heRZkj/y1US+hzWOfIz+1ySCjlfzl6jfIw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0rv4bGecvgQJqGytHIeHDRHl+nXDExqQT37deX+zsw4=;
 b=tLOUvW1OXHiwLQhU73b+CqC08u1JtYK+A1J10JPUWoE1SNw1hqvghvCzXQqfy9aMv55S0v79pyUru9PaDWu2MtScBLS4X0TznxBkxrjWXLfi+NNt/UnjS9ymCB52GLqSTmDJOsem8z8J6dBLFbj/ktn1tmKXYXuR1VRZI7jBHLG0pMIgZy+LsCEd7fbYQjs2RUpIz9KZE/98rKYL1OQYXu6G4pQuc9eA/KL9ttzr6WP9ARxsVCD+BfcoHld9sGm6gmKpaEA7zO4ERoeAj5ECNG+6u1V5KnVNPICO/0veNrZw9lHzNZIy9msScOXu31t/h5s+TbZxHuvu7fFNp5AzcA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=0rv4bGecvgQJqGytHIeHDRHl+nXDExqQT37deX+zsw4=;
 b=3FknY9oRuCYQJBXV5H0bylhL8PvJhAPiE+CcleAEZ64eJ6bjz1ZyzPPlARhlKb/sbN8exsPUBLE18Hu6en7oOIVpijnEDKW8l4EeMUs9n7iuc9bJ1Bxf3iYa8wWMMEslB8juJ21/h01J1l0RzGO7506owmUX+yNsotxosPXqftk=
Received: from MN0PR12MB5978.namprd12.prod.outlook.com (2603:10b6:208:37d::10)
 by PH7PR12MB6418.namprd12.prod.outlook.com (2603:10b6:510:1fe::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 16:02:52 +0000
Received: from MN0PR12MB5978.namprd12.prod.outlook.com
 ([fe80::df7d:bdcf:b449:407b]) by MN0PR12MB5978.namprd12.prod.outlook.com
 ([fe80::df7d:bdcf:b449:407b%7]) with mapi id 15.21.0688.011; Fri, 11 Dec 2026
 16:02:51 +0000
From: "Dong, Ruijing" <Ruijing.Dong@amd.com>
To: "sashiko-reviews@lists.linux.dev" <sashiko-reviews@lists.linux.dev>
CC: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
Subject: RE: [PATCH v3 4/9] drm/amdgpu: add NVE common layer and firmware
 loading
Thread-Topic: [PATCH v3 4/9] drm/amdgpu: add NVE common layer and firmware
 loading
Thread-Index: AQHdiNvKm19pMajhcUOoPKQqS/pYSLdWrUgAgAFSTX4=
Date: Fri, 11 Dec 2026 16:02:51 +0000
Message-ID: <MN0PR12MB597819CE0F892B14C124927595532@MN0PR12MB5978.namprd12.prod.outlook.com>
References: <20261210192156.2354487-1-ruijing.dong@amd.com>
 <20261210192156.2354487-5-ruijing.dong@amd.com>
 <sashiko-outbox-261960@kernel.org>
In-Reply-To: <sashiko-outbox-261960@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MN0PR12MB5978:EE_|PH7PR12MB6418:EE_
x-ms-office365-filtering-correlation-id: 0d4f8e45-63bb-442f-3a55-08df57a035c7
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|18002099003|38070700021|22082099003|261022075727099003|56012099006|261022115727099003|10067099003|261026121527099003|261021123027099003|261021130227099003|261026135527099003|261026140227099003|261022105027099003|261022113327099003|261021121427099003|261021133027099003|261026130827099003|261102123227099003|261028144727099003|261021135927099003|261009223027099003|261009221727099003|261009220027099003|261009223327099003|5023799004|11063799006|4143699003|6133799003|13003099007|261009221227099003|8096899003|3023799007;
x-microsoft-antispam-message-info: 9HDyGrJoUebK0fN+0huVjAqUVTzDvLria+5fL0vdOuawdySisX3vLEg4i99kMCyc3M3nRVMVOkWO2TG3r0xLdG9+2VV1lpi77bF1eM90oigEnGInKJqUVCc9DZ/wGuEzSHylEZM4TsCPekMvcWCg1dWL15huA+0ud4XjXaAATGUSAlJfwmx5XKqDVBXHQL8qN/x0rhVanff0BId3lsyAbJ4pc4F1O2mLQ4uuE7acTZXE/j59Wull3Lz6FYGJ8AA08kdlqvh7QMj0Vbq198HChuF3Qh/qYaROH3xx8jxCJm/VwNBCgWFbcTdj7gX0ox4zBCRuwqLUuTdFNvVwCakaKUfzXV+pdOqt1PmtGEXdy7otC7P30HXsbIo3rCm+Vl+Y/h+gc2cUGyumjqRkMYIomGy23Y2OkNZxL+xJ4w4h6k4oRSKBVb2BFLtjQUahAZzKuU6DTgn4Fbc+dBv6tOWkVidXsjMiSYqirGA+uoBnQCwtBIyLDcg6p7aifOsmhlbQ2eicnRmImvQjNPzA/JFxJx2MSbTc+QcQXb05L7dUdFg9f8mK/Su5DX9jZv8CfpglExJ2FNIiTwzgPOBS3a6bAF04jEPkrLrcoym0O0qyF3iuQRxrFe6yq7JC0Ylrl6CMJaxClX7n8qsIO5FMoUgfik07Z6qYQvklWfAqIEJgl2s=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MN0PR12MB5978.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(38070700021)(22082099003)(261022075727099003)(56012099006)(261022115727099003)(10067099003)(261026121527099003)(261021123027099003)(261021130227099003)(261026135527099003)(261026140227099003)(261022105027099003)(261022113327099003)(261021121427099003)(261021133027099003)(261026130827099003)(261102123227099003)(261028144727099003)(261021135927099003)(261009223027099003)(261009221727099003)(261009220027099003)(261009223327099003)(5023799004)(11063799006)(4143699003)(6133799003)(13003099007)(261009221227099003)(8096899003)(3023799007);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?XpQ3c+2Lkuhc8rBdtBOeSExJc2eZK/SZqoJWfRLzMOtCS1EvRmubpbb95TWS?=
 =?us-ascii?Q?e4XNDsJgZx0AMbhFEqVC8A4bTcB2syOhbUqqN03meMIxT4e4iGSOXvOFYWsK?=
 =?us-ascii?Q?BHJid6enJgH298NwHEl+sVhSIKTgOQbOEEn1GdMWq8jMvhF/S4WK0azhyR6/?=
 =?us-ascii?Q?7PthaiVxTY3WzOyBoaSP0wR8Lq03quEguk6qLgGaKMTa9E8Oatumws6/0ph+?=
 =?us-ascii?Q?6jhXR/7sSKvWDV/538rOFSYQ6H/qJ4/hSEsRY7HaZ4Z83+ej7Ww1df/fmg1W?=
 =?us-ascii?Q?mOaaEUPlFHZ/XbMadjC6w/o4obiAK+Que82Na3MgrXxJe21j5TvI+m6nyZ7j?=
 =?us-ascii?Q?msXj033DwBO4jCjdMijEzFS+Y7JDqgtcbPpoUwQAe4O80sIMJIvYQ9AR6aKZ?=
 =?us-ascii?Q?mBs61jXCMRPfse/b8lLYJtflzlZHA6WaGykayFVRa38JCeXwUg6+G5hno7QG?=
 =?us-ascii?Q?wdmeOsO11Pt32BK5p6y6pi5BleHxRWd8Wywt2bdw+NWCwywDDTNlIYb4q0Rn?=
 =?us-ascii?Q?j1B+GE0+B6YQ847NQK2CMpSy8486ydFGjm4luG6IYsVxlePVjK8RXqi879qk?=
 =?us-ascii?Q?0Su4IXOBhhAYbfCj3CsoN2T4iAGgfX2lEKXTjEoufLZuE8ilUHBOj73BF8G7?=
 =?us-ascii?Q?q7LfhBXFxLdMOSdkyRRiGny7ENnwCXUbtqhanpMrahzlkw8W17X3V1AV3qXa?=
 =?us-ascii?Q?V+8TQGboiavZByAyjmtmEnijSJurYaFyPEsVmOHYhThMoKUOuN+X6odm2MhQ?=
 =?us-ascii?Q?wZCm17mst2VgRGvO1w8clIKgII645duRJn8goZXhy7u8V6TPTBOzPr5iMCTx?=
 =?us-ascii?Q?6YEk3s1WfQ6Y/+x6tMBTZxABeVTltnhYwqiyb6gSnVQePv3SVz8GHPZr/odm?=
 =?us-ascii?Q?Amffs4MUmfLt7RYQCFA+wHVYPTQT5Vvm40SWp69sCgDQOiWwUg0YGCrlFnrF?=
 =?us-ascii?Q?y+3pgEo/OqwRPA8A/Mssinx1N28UkIVU+dUH5guojItGyjkVkUvmhga+BLfX?=
 =?us-ascii?Q?u7ndUY5r7k+QfxhUl5ExPc7JjcEmloW+zICFDY591Vw46UVitRUTGTosO5Dr?=
 =?us-ascii?Q?mCQFo0jvio0Z/k4R3JD6DojDeLNDza8SWBNTmxwccUsT4g67G5PBCS/0zUMJ?=
 =?us-ascii?Q?zidSqtNQx2mYoi8vfft3tFMnlJWaPmmNtL3R6EJRsY5ouCKlN64szrX+H21I?=
 =?us-ascii?Q?bfhFu9KPSRDjMPjD1BUwWyWPjEbCKvNR/NVp81nx6bQJRE7vN2S6TBox2yW8?=
 =?us-ascii?Q?HE+agv8Wnq/l4+GEXZBam96I7boOiGFMV2y+HKaOnVGTba+rtQQvmDxZ0TPB?=
 =?us-ascii?Q?mEUB0cqqTG3ozhHs7/wp8MdV07UCm1+lT2jQAN+tXVECQr+Rpv3lu7KE2ChM?=
 =?us-ascii?Q?U5NqZTvegxgqRYvzNyD6n7LGuSKdYSg7nsbLwhN6I1eDPuhC6g8f2txxlq4P?=
 =?us-ascii?Q?iVVJ9UMvYcKJpA5x7rwDBseJl/Jzis4hKvTUIdN7KcKupj/kAHEIE/RAQlcq?=
 =?us-ascii?Q?3XumDo5CXwZ/WyrTdFomUgtaA3C/rZhZTMpALIetNvzXowsD5P2mLuVUuHgU?=
 =?us-ascii?Q?0IcpCphffQ+VkbBo9zkQAtz+sugPkmXK2w1KUcpenAd2Mh1nOwpzfKLjOhy0?=
 =?us-ascii?Q?cm/yrLSL2psfhU65Ye7bixvHnlxPezFrr+Yh1bAlIo6LkS9Qcn6a2n8stSzt?=
 =?us-ascii?Q?wEtuNu0qlwOUsgd8F3QWK//7nAeKJNWmRdN0i9LZLA/jh+TK?=
Content-Type: multipart/alternative;
 boundary="_000_MN0PR12MB597819CE0F892B14C124927595532MN0PR12MB5978namp_"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MN0PR12MB5978.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0d4f8e45-63bb-442f-3a55-08df57a035c7
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 16:02:51.3130 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: QQVC8teaBHWoxNlGFqsXS4slqnujSqxKP0dyjwntu73qKpEmgXH1mP5VECDgQZLy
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

--_000_MN0PR12MB597819CE0F892B14C124927595532MN0PR12MB5978namp_
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Thanks for the review. Replies below.

> - [Medium] drm/amdgpu: missing NVE firmware header and payload size check=
s

The NVE firmware is parsed like the other IP blocks: amdgpu_ucode_validate(=
)
only checks size_bytes, VPE reads its larger header the same way, and VCN
uses the same default copy in amdgpu_ucode_init_single_fw(). No change
here.

> - [Medium] drm/amdgpu: race re-arming NVE idle_work outside reset_domain-=
>sem

Will be fixed in v4: the idle work will re-arm before up_read(), as
amdgpu_vcn_idle_work_handler() does.

> - [Medium] drm/amdgpu: missing early_fini cancellation of NVE idle_work

Not needed for NVE: amdgpu_device_smu_fini_early() only acts on GC 9.0.0
and older, and NVE's hw_fini runs before the SMU's and cancels the idle
work synchronously outside a reset. If a reset is running at teardown, a
late idle work finds ->gated set by hw_fini and returns without touching
the hardware.

> - [Medium] drm/amdgpu: leak adev->nve.fw on init failure before sw_fini()

Will be fixed in v4: a new early_fini will release the firmware when
sw_init did not run; sw_fini releases it otherwise.

> - [Medium] drm/amdgpu: amdgpu_debugfs_nve_fwlog_read() misses reset_domai=
n->sem

Same as the other debugfs readers of device memory (amdgpu_vram, the VCN
fwlog files): none takes reset_domain->sem. Every header field is checked
and the copy is bounded, so a read during a reset returns old or
incomplete log data at worst.

> - [Medium] drm/amdgpu: amdgpu_nve_idle_release() reads last_used before a=
cquire

Will be fixed in v4: last_used[q] will be read after
amdgpu_nve_queue_busy(), whose acquire pairs with end_use. Until then, the
only effect is an earlier power-off that the next job undoes.

> - [Medium] drm/amdgpu: order-6 kzalloc in amdgpu_xcp_mgr_init() from AMDG=
PU_HW_IP_NUM

Correct, struct amdgpu_xcp_mgr grows from an order-5 to an order-6
allocation. It is allocated once per probe and only on GPUs with an XCP
manager, and it was already order 5 before this series.

> - [Medium] drm/amdgpu: AMDGPU_HW_IP_NUM doubles amdgpu_ctx slab and fini =
atomic RMWs

Correct and small: struct amdgpu_ctx moves from kmalloc-512 to
kmalloc-1k, once per user context, and the extra atomic adds in
amdgpu_ctx_fini() add zero for unused slots. It is the cost of the new
HW IP types, as it was for VPE.

> - [Medium] drm/amdgpu: amdgpu_nve_idle_release() strands slices on failed=
 gate

The resume part will be fixed in v4: nve_v0_5_resume() will clear the
slice mask on a non-S0ix resume, as smu_resume() does. A failed power-off
at idle is logged and not retried in a loop; the slices stay on and are
tracked as on, so the next job starts on them and its idle gate tries
again.

> - [Medium] drm/amdgpu: missing NVE ucode mappings in psp_v15_0_3_get_fw_t=
ype()

The PSP 15.0.3 mapping comes with the NVE 0.5.0 support, which follows
this series. This series adds the NVE firmware types to the common PSP
mapping.

> - [Low] drm/amdgpu: missing LE and IOMEM accessors in amdgpu_nve_fwlog_fe=
tch()

Same as the VCN log: amdgpu_debugfs_vcn_fwlog_read() reads its host-endian
header with plain loads from the same kind of BO, and the other structures
shared with the NVE firmware are host-endian too. These are aligned loads.

> - [Low] drm/amdgpu: unguarded raw VRAM write in amdgpu_nve_update_addr()

This runs only in sw_init during probe, and remove (which unplugs the drm
device) waits for probe to finish, so there is no unplug window. The store
is redundant but harmless; amdgpu_vcn_resume() also passes a plain pointer
to memset_io().

> - [Low] drm/amdgpu: NVE fwlog read advances rptr before copy_to_user()

Yes, a faulting buffer drops the fetched entries, as in devkmsg_read(),
which also advances its sequence before copy_to_user(). rptr is updated
under fw_log.lock, which the job path also takes, so copy_to_user() runs
after the lock is dropped.

Thanks,
Ruijing
________________________________
From: sashiko-bot@kernel.org <sashiko-bot@kernel.org>
Sent: Thursday, 10 December 2026 19:49:00
To: Dong, Ruijing <Ruijing.Dong@amd.com>; amd-gfx@lists.freedesktop.org <am=
d-gfx@lists.freedesktop.org>
Subject: Re: [PATCH v3 4/9] drm/amdgpu: add NVE common layer and firmware l=
oading

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [Medium] drm/amdgpu: missing NVE firmware header and payload size
  checks
- [Medium] drm/amdgpu: race re-arming NVE idle_work outside
  reset_domain->sem
- [Medium] drm/amdgpu: missing early_fini cancellation of NVE idle_work
- [Medium] drm/amdgpu: leak adev->nve.fw on init failure before
  sw_fini()
- [Medium] drm/amdgpu: amdgpu_debugfs_nve_fwlog_read() misses
  reset_domain->sem
- [Medium] drm/amdgpu: amdgpu_nve_idle_release() reads last_used before
  acquire
- [Medium] drm/amdgpu: order-6 kzalloc in amdgpu_xcp_mgr_init() from
  AMDGPU_HW_IP_NUM
- [Medium] drm/amdgpu: AMDGPU_HW_IP_NUM doubles amdgpu_ctx slab and fini
  atomic RMWs
- [Medium] drm/amdgpu: amdgpu_nve_idle_release() strands slices on
  failed gate
- [Medium] drm/amdgpu: missing NVE ucode mappings in
  psp_v15_0_3_get_fw_type()
- [Low] drm/amdgpu: missing LE and IOMEM accessors in
  amdgpu_nve_fwlog_fetch()
- [Low] drm/amdgpu: unguarded raw VRAM write in amdgpu_nve_update_addr()
- [Low] drm/amdgpu: NVE fwlog read advances rptr before copy_to_user()
--

commit cd9fdc46cb73888a075af4bb59cf336ebc0c22ba
Author: Ruijing Dong <ruijing.dong@amd.com>

drm/amdgpu: add NVE common layer and firmware loading

This commit adds the device-wide NVE state, common helper layer, single-bun=
dle
firmware loading, queue table, interrupt handling, debugfs firmware log
reader, and new NVE hardware IP and ring types.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_nve.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_nve.c
> new file mode 100644
> index 0000000000000..4e50f338138d9
> --- /dev/null
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_nve.c
> @@ -0,0 +1,958 @@

[ ... ]

> +     fw_hdr =3D (const struct common_firmware_header *) adev->nve.fw->da=
ta;
> +     version_major =3D le16_to_cpu(fw_hdr->header_version_major);
> +
> +     switch (version_major) {
> +     case 1:
> +             nve_hdr =3D (const struct nve_firmware_header_v1_0 *) adev-=
>nve.fw->data;
> +
> +             NVE_LOAD_SS_INFO(&adev->nve, nve_hdr, sss, NVE_SUB_SYSTEM__=
SSS);
> +             NVE_LOAD_SS_INFO(&adev->nve, nve_hdr, dss, NVE_SUB_SYSTEM__=
DSS);
> +             NVE_LOAD_SS_INFO(&adev->nve, nve_hdr, ess, NVE_SUB_SYSTEM__=
ESS);
> +             NVE_LOAD_SS_INFO(&adev->nve, nve_hdr, vpp, NVE_SUB_SYSTEM__=
VPP);

[Severity: Medium]
Can this read past the end of adev->nve.fw->data when loading a truncated o=
r
corrupted firmware binary?

amdgpu_ucode_validate() only checks that fw->size equals hdr->size_bytes, s=
o
it does not enforce a minimum size covering struct common_firmware_header o=
r
struct nve_firmware_header_v1_0.  Similarly, amdgpu_nve_setup_ucode() store=
s
le32_to_cpu(hdr->ucode_size_bytes) without checking that
ucode_array_offset_bytes + ucode_size_bytes fits within adev->nve.fw->size
before amdgpu_ucode_init_single_fw() copies it with memcpy().

[ ... ]

> +     for (int q =3D 0; q < NVE_QUEUE_TYPE__MAX; q++) {
> +             unsigned long last =3D READ_ONCE(vinst->last_used[q]);
> +             unsigned long now =3D jiffies;
> +             unsigned long until =3D last + AMDGPU_NVE_GATE_DELAY;
> +             unsigned long wait;
> +
> +             /* A fence that ends does not queue this work: look again l=
ater. */
> +             if (amdgpu_nve_queue_busy(vinst, q))
> +                     wait =3D AMDGPU_NVE_GATE_DELAY;
> +             else if (time_in_range_open(now, last, until))
> +                     wait =3D until - now;
> +             else
> +                     continue;

[Severity: Medium]
Does reading vinst->last_used[q] before amdgpu_nve_queue_busy() defeat the
acquire-release ordering with amdgpu_nve_ring_end_use()?

CPU0                              CPU1
amdgpu_nve_idle_release()
  last =3D READ_ONCE(last_used[q])  /* stale, expired */
                                  amdgpu_nve_ring_end_use()
                                    WRITE_ONCE(last_used[q], jiffies)
                                    atomic_dec_and_test(&submit_cnt[q])
  amdgpu_nve_queue_busy(vinst, q)
    atomic_read_acquire(...) =3D=3D 0
  time_in_range_open(...) =3D=3D false  <-- skips q, gates prematurely

Because last_used[q] is loaded before atomic_read_acquire(&submit_cnt[q]), =
a
submission that finishes in that window (or load reordering on weakly order=
ed
architectures) lets idle_release() evaluate the stale timestamp and release
the queue's slices or gate NVE immediately without honoring
AMDGPU_NVE_GATE_DELAY.  Checking amdgpu_nve_queue_busy() first and loading
last_used[q] and jiffies in the else branch would restore the pairing.

[ ... ]

> +     WRITE_ONCE(vinst->gated, true);
> +     /* Pairs with smp_mb__after_atomic() in begin_use. */
> +     smp_mb();
> +     if (amdgpu_nve_inst_busy(vinst)) {
> +             WRITE_ONCE(vinst->gated, false);
> +             return AMDGPU_NVE_GATE_DELAY;
> +     }
> +
> +     r =3D vinst->set_pg_state(vinst, AMD_PG_STATE_GATE, 0);
> +     if (r)
> +             dev_err(vinst->adev->dev, "NVE[%d]: power off failed (%d)\n=
",
> +                     vinst->inst, r);
> +
> +     return 0;
> +}

[Severity: Medium]
Does returning 0 with vinst->gated left true strand powered-on slices if
vinst->set_pg_state(vinst, AMD_PG_STATE_GATE, 0) fails?

When amdgpu_nve_pg_power_switch_off() fails, it restores pg->slices so the
slices remain tracked as powered on, yet idle_release() logs the error, kee=
ps
vinst->gated set, and does not reschedule idle_work.  Because subsequent ru=
ns
return early on vinst->gated, those slices stay on indefinitely while idle,
and if they remain set across a non-S0ix suspend/resume where smu_resume()
clears smu->nve_slices.on, amdgpu_nve_pg_power_switch_on() masks out the
stale pg->slices bits and skips powering them back on.

> +static void amdgpu_nve_idle_work_handler(struct work_struct *work)
> +{
> +     struct amdgpu_nve_inst *vinst =3D
> +             container_of(work, struct amdgpu_nve_inst, idle_work.work);
> +     unsigned long delay;
> +
> +     down_read(&vinst->adev->reset_domain->sem);
> +     scoped_guard(mutex, &vinst->reset_mutex)
> +             delay =3D amdgpu_nve_idle_release(vinst);
> +     up_read(&vinst->adev->reset_domain->sem);
> +
> +     if (delay)
> +             schedule_delayed_work(&vinst->idle_work, delay);
> +}

[Severity: Medium]
Can re-arming idle_work after up_read(&vinst->adev->reset_domain->sem) defe=
at
amdgpu_nve_cancel_idle_work() during a GPU reset?

CPU0                              CPU1
amdgpu_nve_idle_work_handler()
  delay =3D amdgpu_nve_idle_release()
  up_read(&reset_domain->sem)
                                  amdgpu_device_gpu_recover()
                                    down_write(&reset_domain->sem)
                                    ...
                                    amdgpu_nve_cancel_idle_work()
                                      cancel_delayed_work(&idle_work)
  schedule_delayed_work(&idle_work, delay)  <-- re-armed after cancel

Because amdgpu_nve_cancel_idle_work() uses non-synchronous
cancel_delayed_work() while amdgpu_in_reset() is true, it relies on
reset_domain->sem to stop an in-flight worker from queueing new work.  A
stale work item surviving reset can then gate NVE prematurely once the rese=
t
releases the lock.  Keeping schedule_delayed_work() before up_read(), as in
amdgpu_vcn_idle_work_handler(), would close this race.

[ ... ]

> +     /* cmd fence buffer */
> +     cmd_ring_ctrl->fence_gpu_addr =3D base_gpu + offsets->cmd_fence_buf=
_off;
> +     cmd_ring_ctrl->fence_cpu_addr =3D base_cpu + offsets->cmd_fence_buf=
_off;
> +     WRITE_ONCE(*(u64 *)cmd_ring_ctrl->fence_cpu_addr, 0);
> +     cmd_ring_ctrl->fence_seq =3D 0;

[Severity: Low]
Is this raw 64-bit store to cmd_ring_ctrl->fence_cpu_addr safe outside
drm_dev_enter()/drm_dev_exit() and without an I/O accessor?

context.vcpu_bo is allocated in VRAM when available, so amdgpu_nve_sw_init(=
)
just zeroed the whole buffer with memset_io() inside drm_dev_enter() before
calling amdgpu_nve_update_addr(), making this store redundant as well as
unguarded against hot-unplug or strict-IOMEM ordering.  Also, the memset_io=
()
calls in amdgpu_nve_resume() and amdgpu_nve_sw_init() pass plain void *
context.cpu_addr without an __iomem annotation.

[ ... ]

> +err_free_bo:
> +     amdgpu_bo_free_kernel(&adev->nve.inst[i].post_load_mem.vcpu_bo,
> +                           &adev->nve.inst[i].post_load_mem.gpu_addr,
> +                           &adev->nve.inst[i].post_load_mem.cpu_addr);
> +     amdgpu_bo_free_kernel(&adev->nve.inst[i].context.vcpu_bo,
> +                           &adev->nve.inst[i].context.gpu_addr,
> +                           &adev->nve.inst[i].context.cpu_addr);
> +err_free_log:
> +     amdgpu_nve_fwlog_fini(&adev->nve.inst[i]);
> +     mutex_destroy(&adev->nve.inst[i].fw_log.lock);
> +     return r;
> +}

[Severity: Medium]
Does adev->nve.fw leak if driver initialization fails after
amdgpu_nve_early_init() succeeds and before NVE sw_init completes?

amdgpu_nve_early_init() requests the firmware into adev->nve.fw for instanc=
e
0, and the only amdgpu_ucode_release(&adev->nve.fw) call is in
amdgpu_nve_sw_fini().  Because amdgpu_device_ip_fini() skips sw_fini() when
status.sw is false, any failure in amdgpu_nve_sw_init() or in another IP
block's init before NVE sw_init succeeds leaks the loaded firmware image.

> +int amdgpu_nve_sw_fini(struct amdgpu_device *adev, int i)
> +{
> +     int j;
> +
> +     /* Never called in a reset. */
> +     cancel_delayed_work_sync(&adev->nve.inst[i].idle_work);

[Severity: Medium]
Is cancelling idle_work synchronously only in amdgpu_nve_sw_fini() too late
during device unload or PCI removal?

amdgpu_device_ip_fini_early() tears down the SMU via
amdgpu_device_smu_fini_early() before running IP hw_fini callbacks, and
sw_fini() does not run until amdgpu_driver_release_kms() after the last DRM
file descriptor closes and MMIO/PCI have been torn down.  Without an
early_fini callback to call cancel_delayed_work_sync() (matching
amdgpu_vcn_early_fini()), an armed idle_work can invoke set_power or
set_pg_state() against a shut-down SMU or unmapped hardware.

[ ... ]

> +     /* Page is shared with FW; snapshot and validate before use. */
> +     depth      =3D READ_ONCE(ctl->depth);
> +     entry_size =3D READ_ONCE(ctl->entry_size);

[ ... ]

> +     write_idx =3D READ_ONCE(ctl->wptr);
> +     /* Pair with FW writes to slot data + counts before it advances wpt=
r. */
> +     dma_rmb();
> +
> +     read_idx =3D sub->rptr;
> +     if (read_idx >=3D depth || write_idx >=3D depth)
> +             return -EIO;
> +     if (read_idx =3D=3D write_idx)
> +             return 0;
> +
> +     while (read_idx !=3D write_idx) {
> +             unsigned int n =3D READ_ONCE(counts[read_idx]);

[Severity: Low]
Should these reads from the VRAM-backed firmware log BO use I/O and
little-endian accessors instead of plain host-endian READ_ONCE()?

struct amdgpu_nve_fw_log uses host-endian uint32_t fields, and
amdgpu_nve_fwlog_fetch() reads ctl->depth, ctl->entry_size, ctl->wptr, and
counts[read_idx] directly from the same VRAM BO where memcpy_fromio() is
used.  On big-endian hosts, reading byte-swapped values causes -EIO or
clamps small message lengths to entry_size, returning trailing VRAM bytes t=
o
userspace.

[ ... ]

> +     PM_RUNTIME_ACQUIRE_IF_ENABLED_AUTOSUSPEND(inst->adev->dev, pm);
> +     r =3D PM_RUNTIME_ACQUIRE_ERR(&pm);
> +     if (r)
> +             return r;
> +
> +     guard(mutex)(&sub->read_lock);
> +
> +     if (!drm_dev_enter(adev_to_drm(inst->adev), &idx))
> +             return -ENODEV;
> +     total =3D amdgpu_nve_fwlog_fetch(inst, fwlog_file->type, sub->bounc=
e,
> +                                    min_t(size_t, size, AMDGPU_NVE_FW_LO=
G_SIZE));
> +     drm_dev_exit(idx);

[Severity: Medium]
Can amdgpu_debugfs_nve_fwlog_read() read BAR0 VRAM during a full GPU ASIC
reset?

drm_dev_enter() only guards against hot-unplug, and amdgpu_nve_fwlog_fetch(=
)
only takes inst->fw_log.lock, which GPU recovery does not acquire until
resume reinitializes NVE.  Without holding inst->adev->reset_domain->sem fo=
r
read around amdgpu_nve_fwlog_fetch(), a concurrent debugfs read can issue
PCIe BAR0 reads while the ASIC is resetting.

> +     if (total <=3D 0)
> +             return total;
> +
> +     if (copy_to_user(buf, sub->bounce, total))
> +             return -EFAULT;

[Severity: Low]
Does a failing copy_to_user() permanently discard the firmware log entries
just fetched?

amdgpu_nve_fwlog_fetch() advances sub->rptr before returning, so returning
-EFAULT here drops those unread entries instead of leaving sub->rptr
unchanged until the copy succeeds.

> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c b/drivers/gpu/drm/am=
d/amdgpu/amdgpu_psp.c
> index 2e97a69bb00e5..91d80f38ec1fd 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c
> @@ -3869,6 +3869,12 @@ int amdgpu_psp_get_fw_type(struct amdgpu_firmware_=
info *ucode,
>        case AMDGPU_UCODE_ID_MP5:
>                *type =3D GFX_FW_TYPE_MP5;
>                break;
> +     case AMDGPU_UCODE_ID_NVE:
> +             *type =3D GFX_FW_TYPE_NVE_UCODE;
> +             break;
> +     case AMDGPU_UCODE_ID_NVE_POST_LOAD:
> +             *type =3D GFX_FW_TYPE_NVE_POST_LOAD;
> +             break;
>        case AMDGPU_UCODE_ID_MAXIMUM:
>        default:
>                return -EINVAL;

[Severity: Medium]
Should psp_v15_0_3_get_fw_type() also map AMDGPU_UCODE_ID_NVE and
AMDGPU_UCODE_ID_NVE_POST_LOAD?

psp_get_fw_type() dispatches exclusively to psp->funcs->get_fw_type() when
set without falling back to amdgpu_psp_get_fw_type().  Because
psp_v15_0_3_funcs overrides .get_fw_type with psp_v15_0_3_get_fw_type(),
loading NVE firmware on an MP0 15.0.3 ASIC will fail with -EINVAL.

> diff --git a/include/uapi/drm/amdgpu_drm.h b/include/uapi/drm/amdgpu_drm.=
h
> index 894fca0a79cc9..002d85db0258a 100644
> --- a/include/uapi/drm/amdgpu_drm.h
> +++ b/include/uapi/drm/amdgpu_drm.h
> @@ -959,7 +959,15 @@ struct drm_amdgpu_gem_va {
>  #define AMDGPU_HW_IP_VCN_ENC      7
>  #define AMDGPU_HW_IP_VCN_JPEG     8
>  #define AMDGPU_HW_IP_VPE          9
> -#define AMDGPU_HW_IP_NUM          10
> +#define AMDGPU_HW_IP_NVE          10
> +#define AMDGPU_HW_IP_NVE_DEC      AMDGPU_HW_IP_NVE
> +#define AMDGPU_HW_IP_NVE_JPEG     11
> +#define AMDGPU_HW_IP_NVE_ENC      12
> +#define AMDGPU_HW_IP_NVE_VPP      13
> +#define AMDGPU_HW_IP_NVE_AES_0    14
> +#define AMDGPU_HW_IP_NVE_AES_1    15
> +#define AMDGPU_HW_IP_NVE_VPP_ML   16
> +#define AMDGPU_HW_IP_NUM          17

[Severity: Medium]
Does bumping AMDGPU_HW_IP_NUM from 10 to 17 push the physically contiguous
kzalloc_obj(*xcp_mgr) in amdgpu_xcp_mgr_init() to an order-6 allocation?

struct amdgpu_xcp embeds gpu_sched[AMDGPU_HW_IP_NUM][AMDGPU_RING_PRIO_MAX] =
by
value and struct amdgpu_xcp_mgr embeds eight of them, growing xcp_mgr from
about 127 KiB (order-5) to about 215 KiB (order-6, 256 KiB).  That increase=
s
compaction stalls and -ENOMEM probe failures on fragmented multi-GPU system=
s;
switching amdgpu_xcp_mgr_init() and amdgpu_device_fini_sw() to
kvzalloc_obj()/kvfree() would avoid requiring physically contiguous pages.

[Severity: Medium]
Does expanding AMDGPU_HW_IP_NUM to 17 also double the slab footprint of
struct amdgpu_ctx and add 28 unconditional atomic64_add() RMWs to
amdgpu_ctx_fini()?

Growing entities[AMDGPU_HW_IP_NUM][AMDGPU_MAX_ENTITY_NUM] pushes struct
amdgpu_ctx from 384 bytes (kmalloc-512) to 608 bytes (kmalloc-1k) for every
DRM context across all AMD GPUs, and amdgpu_ctx_fini() executes
atomic64_add() on mgr->time_spend[i] for every slot even when
ctx->entities[i][j] is NULL.

--
Sashiko AI review * https://sashiko.dev/#/patchset/20261210192156.2354487-1=
-ruijing.dong@amd.com?part=3D4

--_000_MN0PR12MB597819CE0F892B14C124927595532MN0PR12MB5978namp_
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
&gt; - [Medium] drm/amdgpu: missing NVE firmware header and payload size ch=
ecks<br>
<br>
The NVE firmware is parsed like the other IP blocks: amdgpu_ucode_validate(=
)<br>
only checks size_bytes, VPE reads its larger header the same way, and VCN<b=
r>
uses the same default copy in amdgpu_ucode_init_single_fw(). No change<br>
here.<br>
<br>
&gt; - [Medium] drm/amdgpu: race re-arming NVE idle_work outside reset_doma=
in-&gt;sem<br>
<br>
Will be fixed in v4: the idle work will re-arm before up_read(), as<br>
amdgpu_vcn_idle_work_handler() does.<br>
<br>
&gt; - [Medium] drm/amdgpu: missing early_fini cancellation of NVE idle_wor=
k<br>
<br>
Not needed for NVE: amdgpu_device_smu_fini_early() only acts on GC 9.0.0<br=
>
and older, and NVE's hw_fini runs before the SMU's and cancels the idle<br>
work synchronously outside a reset. If a reset is running at teardown, a<br=
>
late idle work finds -&gt;gated set by hw_fini and returns without touching=
<br>
the hardware.<br>
<br>
&gt; - [Medium] drm/amdgpu: leak adev-&gt;nve.fw on init failure before sw_=
fini()<br>
<br>
Will be fixed in v4: a new early_fini will release the firmware when<br>
sw_init did not run; sw_fini releases it otherwise.<br>
<br>
&gt; - [Medium] drm/amdgpu: amdgpu_debugfs_nve_fwlog_read() misses reset_do=
main-&gt;sem<br>
<br>
Same as the other debugfs readers of device memory (amdgpu_vram, the VCN<br=
>
fwlog files): none takes reset_domain-&gt;sem. Every header field is checke=
d<br>
and the copy is bounded, so a read during a reset returns old or<br>
incomplete log data at worst.<br>
<br>
&gt; - [Medium] drm/amdgpu: amdgpu_nve_idle_release() reads last_used befor=
e acquire<br>
<br>
Will be fixed in v4: last_used[q] will be read after<br>
amdgpu_nve_queue_busy(), whose acquire pairs with end_use. Until then, the<=
br>
only effect is an earlier power-off that the next job undoes.<br>
<br>
&gt; - [Medium] drm/amdgpu: order-6 kzalloc in amdgpu_xcp_mgr_init() from A=
MDGPU_HW_IP_NUM<br>
<br>
Correct, struct amdgpu_xcp_mgr grows from an order-5 to an order-6<br>
allocation. It is allocated once per probe and only on GPUs with an XCP<br>
manager, and it was already order 5 before this series.<br>
<br>
&gt; - [Medium] drm/amdgpu: AMDGPU_HW_IP_NUM doubles amdgpu_ctx slab and fi=
ni atomic RMWs<br>
<br>
Correct and small: struct amdgpu_ctx moves from kmalloc-512 to<br>
kmalloc-1k, once per user context, and the extra atomic adds in<br>
amdgpu_ctx_fini() add zero for unused slots. It is the cost of the new<br>
HW IP types, as it was for VPE.<br>
<br>
&gt; - [Medium] drm/amdgpu: amdgpu_nve_idle_release() strands slices on fai=
led gate<br>
<br>
The resume part will be fixed in v4: nve_v0_5_resume() will clear the<br>
slice mask on a non-S0ix resume, as smu_resume() does. A failed power-off<b=
r>
at idle is logged and not retried in a loop; the slices stay on and are<br>
tracked as on, so the next job starts on them and its idle gate tries<br>
again.<br>
<br>
&gt; - [Medium] drm/amdgpu: missing NVE ucode mappings in psp_v15_0_3_get_f=
w_type()<br>
<br>
The PSP 15.0.3 mapping comes with the NVE 0.5.0 support, which follows<br>
this series. This series adds the NVE firmware types to the common PSP<br>
mapping.<br>
<br>
&gt; - [Low] drm/amdgpu: missing LE and IOMEM accessors in amdgpu_nve_fwlog=
_fetch()<br>
<br>
Same as the VCN log: amdgpu_debugfs_vcn_fwlog_read() reads its host-endian<=
br>
header with plain loads from the same kind of BO, and the other structures<=
br>
shared with the NVE firmware are host-endian too. These are aligned loads.<=
br>
<br>
&gt; - [Low] drm/amdgpu: unguarded raw VRAM write in amdgpu_nve_update_addr=
()<br>
<br>
This runs only in sw_init during probe, and remove (which unplugs the drm<b=
r>
device) waits for probe to finish, so there is no unplug window. The store<=
br>
is redundant but harmless; amdgpu_vcn_resume() also passes a plain pointer<=
br>
to memset_io().<br>
<br>
&gt; - [Low] drm/amdgpu: NVE fwlog read advances rptr before copy_to_user()=
<br>
<br>
Yes, a faulting buffer drops the fetched entries, as in devkmsg_read(),<br>
which also advances its sequence before copy_to_user(). rptr is updated<br>
under fw_log.lock, which the job path also takes, so copy_to_user() runs<br=
>
after the lock is dropped.<br>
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
<b>Sent:</b> Thursday, 10 December 2026 19:49:00<br>
<b>To:</b> Dong, Ruijing &lt;Ruijing.Dong@amd.com&gt;; amd-gfx@lists.freede=
sktop.org &lt;amd-gfx@lists.freedesktop.org&gt;<br>
<b>Subject:</b> Re: [PATCH v3 4/9] drm/amdgpu: add NVE common layer and fir=
mware loading</span><o:p></o:p></p>
<p class=3D"MsoNormal">&nbsp;<o:p></o:p></p>
</div>
<p class=3D"MsoNormal"><span style=3D"font-size:11.0pt">Thank you for your =
contribution! Sashiko AI review found 13 potential<br>
issues to consider:<br>
- [Medium] drm/amdgpu: missing NVE firmware header and payload size<br>
&nbsp; checks<br>
- [Medium] drm/amdgpu: race re-arming NVE idle_work outside<br>
&nbsp; reset_domain-&gt;sem<br>
- [Medium] drm/amdgpu: missing early_fini cancellation of NVE idle_work<br>
- [Medium] drm/amdgpu: leak adev-&gt;nve.fw on init failure before<br>
&nbsp; sw_fini()<br>
- [Medium] drm/amdgpu: amdgpu_debugfs_nve_fwlog_read() misses<br>
&nbsp; reset_domain-&gt;sem<br>
- [Medium] drm/amdgpu: amdgpu_nve_idle_release() reads last_used before<br>
&nbsp; acquire<br>
- [Medium] drm/amdgpu: order-6 kzalloc in amdgpu_xcp_mgr_init() from<br>
&nbsp; AMDGPU_HW_IP_NUM<br>
- [Medium] drm/amdgpu: AMDGPU_HW_IP_NUM doubles amdgpu_ctx slab and fini<br=
>
&nbsp; atomic RMWs<br>
- [Medium] drm/amdgpu: amdgpu_nve_idle_release() strands slices on<br>
&nbsp; failed gate<br>
- [Medium] drm/amdgpu: missing NVE ucode mappings in<br>
&nbsp; psp_v15_0_3_get_fw_type()<br>
- [Low] drm/amdgpu: missing LE and IOMEM accessors in<br>
&nbsp; amdgpu_nve_fwlog_fetch()<br>
- [Low] drm/amdgpu: unguarded raw VRAM write in amdgpu_nve_update_addr()<br=
>
- [Low] drm/amdgpu: NVE fwlog read advances rptr before copy_to_user()<br>
--<br>
<br>
commit cd9fdc46cb73888a075af4bb59cf336ebc0c22ba<br>
Author: Ruijing Dong &lt;ruijing.dong@amd.com&gt;<br>
<br>
drm/amdgpu: add NVE common layer and firmware loading<br>
<br>
This commit adds the device-wide NVE state, common helper layer, single-bun=
dle<br>
firmware loading, queue table, interrupt handling, debugfs firmware log<br>
reader, and new NVE hardware IP and ring types.<br>
<br>
&gt; diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_nve.c b/drivers/gpu/drm=
/amd/amdgpu/amdgpu_nve.c<br>
&gt; new file mode 100644<br>
&gt; index 0000000000000..4e50f338138d9<br>
&gt; --- /dev/null<br>
&gt; +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_nve.c<br>
&gt; @@ -0,0 +1,958 @@<br>
<br>
[ ... ]<br>
<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; fw_hdr =3D (const struct common_firmware_hea=
der *) adev-&gt;nve.fw-&gt;data;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; version_major =3D le16_to_cpu(fw_hdr-&gt;hea=
der_version_major);<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; switch (version_major) {<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; case 1:<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; nve_hdr =3D (const struct nve_firmware_header_v1_0 *) adev-&gt;nve.fw-&=
gt;data;<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; NVE_LOAD_SS_INFO(&amp;adev-&gt;nve, nve_hdr, sss, NVE_SUB_SYSTEM__SSS);=
<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; NVE_LOAD_SS_INFO(&amp;adev-&gt;nve, nve_hdr, dss, NVE_SUB_SYSTEM__DSS);=
<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; NVE_LOAD_SS_INFO(&amp;adev-&gt;nve, nve_hdr, ess, NVE_SUB_SYSTEM__ESS);=
<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; NVE_LOAD_SS_INFO(&amp;adev-&gt;nve, nve_hdr, vpp, NVE_SUB_SYSTEM__VPP);=
<br>
<br>
[Severity: Medium]<br>
Can this read past the end of adev-&gt;nve.fw-&gt;data when loading a trunc=
ated or<br>
corrupted firmware binary?<br>
<br>
amdgpu_ucode_validate() only checks that fw-&gt;size equals hdr-&gt;size_by=
tes, so<br>
it does not enforce a minimum size covering struct common_firmware_header o=
r<br>
struct nve_firmware_header_v1_0.&nbsp; Similarly, amdgpu_nve_setup_ucode() =
stores<br>
le32_to_cpu(hdr-&gt;ucode_size_bytes) without checking that<br>
ucode_array_offset_bytes + ucode_size_bytes fits within adev-&gt;nve.fw-&gt=
;size<br>
before amdgpu_ucode_init_single_fw() copies it with memcpy().<br>
<br>
[ ... ]<br>
<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; for (int q =3D 0; q &lt; NVE_QUEUE_TYPE__MAX=
; q++) {<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; unsigned long last =3D READ_ONCE(vinst-&gt;last_used[q]);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; unsigned long now =3D jiffies;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; unsigned long until =3D last + AMDGPU_NVE_GATE_DELAY;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; unsigned long wait;<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; /* A fence that ends does not queue this work: look again later. */<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; if (amdgpu_nve_queue_busy(vinst, q))<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; wait =3D AMDGPU_NVE_GAT=
E_DELAY;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; else if (time_in_range_open(now, last, until))<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; wait =3D until - now;<b=
r>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; else<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; continue;<br>
<br>
[Severity: Medium]<br>
Does reading vinst-&gt;last_used[q] before amdgpu_nve_queue_busy() defeat t=
he<br>
acquire-release ordering with amdgpu_nve_ring_end_use()?<br>
<br>
CPU0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp; CPU1<br>
amdgpu_nve_idle_release()<br>
&nbsp; last =3D READ_ONCE(last_used[q])&nbsp; /* stale, expired */<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; amdgpu_nve_ring_end_use()<=
br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; WRITE_ONCE(las=
t_used[q], jiffies)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; atomic_dec_and=
_test(&amp;submit_cnt[q])<br>
&nbsp; amdgpu_nve_queue_busy(vinst, q)<br>
&nbsp;&nbsp;&nbsp; atomic_read_acquire(...) =3D=3D 0<br>
&nbsp; time_in_range_open(...) =3D=3D false&nbsp; &lt;-- skips q, gates pre=
maturely<br>
<br>
Because last_used[q] is loaded before atomic_read_acquire(&amp;submit_cnt[q=
]), a<br>
submission that finishes in that window (or load reordering on weakly order=
ed<br>
architectures) lets idle_release() evaluate the stale timestamp and release=
<br>
the queue's slices or gate NVE immediately without honoring<br>
AMDGPU_NVE_GATE_DELAY.&nbsp; Checking amdgpu_nve_queue_busy() first and loa=
ding<br>
last_used[q] and jiffies in the else branch would restore the pairing.<br>
<br>
[ ... ]<br>
<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; WRITE_ONCE(vinst-&gt;gated, true);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; /* Pairs with smp_mb__after_atomic() in begi=
n_use. */<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; smp_mb();<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; if (amdgpu_nve_inst_busy(vinst)) {<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; WRITE_ONCE(vinst-&gt;gated, false);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; return AMDGPU_NVE_GATE_DELAY;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; }<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; r =3D vinst-&gt;set_pg_state(vinst, AMD_PG_S=
TATE_GATE, 0);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; if (r)<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; dev_err(vinst-&gt;adev-&gt;dev, &quot;NVE[%d]: power off failed (%d)\n&=
quot;,<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; vinst-&gt;inst, r);<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; return 0;<br>
&gt; +}<br>
<br>
[Severity: Medium]<br>
Does returning 0 with vinst-&gt;gated left true strand powered-on slices if=
<br>
vinst-&gt;set_pg_state(vinst, AMD_PG_STATE_GATE, 0) fails?<br>
<br>
When amdgpu_nve_pg_power_switch_off() fails, it restores pg-&gt;slices so t=
he<br>
slices remain tracked as powered on, yet idle_release() logs the error, kee=
ps<br>
vinst-&gt;gated set, and does not reschedule idle_work.&nbsp; Because subse=
quent runs<br>
return early on vinst-&gt;gated, those slices stay on indefinitely while id=
le,<br>
and if they remain set across a non-S0ix suspend/resume where smu_resume()<=
br>
clears smu-&gt;nve_slices.on, amdgpu_nve_pg_power_switch_on() masks out the=
<br>
stale pg-&gt;slices bits and skips powering them back on.<br>
<br>
&gt; +static void amdgpu_nve_idle_work_handler(struct work_struct *work)<br=
>
&gt; +{<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; struct amdgpu_nve_inst *vinst =3D<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; container_of(work, struct amdgpu_nve_inst, idle_work.work);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; unsigned long delay;<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; down_read(&amp;vinst-&gt;adev-&gt;reset_doma=
in-&gt;sem);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; scoped_guard(mutex, &amp;vinst-&gt;reset_mut=
ex)<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; delay =3D amdgpu_nve_idle_release(vinst);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; up_read(&amp;vinst-&gt;adev-&gt;reset_domain=
-&gt;sem);<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; if (delay)<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; schedule_delayed_work(&amp;vinst-&gt;idle_work, delay);<br>
&gt; +}<br>
<br>
[Severity: Medium]<br>
Can re-arming idle_work after up_read(&amp;vinst-&gt;adev-&gt;reset_domain-=
&gt;sem) defeat<br>
amdgpu_nve_cancel_idle_work() during a GPU reset?<br>
<br>
CPU0&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&n=
bsp;&nbsp;&nbsp;&nbsp;&nbsp; CPU1<br>
amdgpu_nve_idle_work_handler()<br>
&nbsp; delay =3D amdgpu_nve_idle_release()<br>
&nbsp; up_read(&amp;reset_domain-&gt;sem)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; amdgpu_device_gpu_recover(=
)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; down_write(&am=
p;reset_domain-&gt;sem)<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ...<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; amdgpu_nve_can=
cel_idle_work()<br>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; ca=
ncel_delayed_work(&amp;idle_work)<br>
&nbsp; schedule_delayed_work(&amp;idle_work, delay)&nbsp; &lt;-- re-armed a=
fter cancel<br>
<br>
Because amdgpu_nve_cancel_idle_work() uses non-synchronous<br>
cancel_delayed_work() while amdgpu_in_reset() is true, it relies on<br>
reset_domain-&gt;sem to stop an in-flight worker from queueing new work.&nb=
sp; A<br>
stale work item surviving reset can then gate NVE prematurely once the rese=
t<br>
releases the lock.&nbsp; Keeping schedule_delayed_work() before up_read(), =
as in<br>
amdgpu_vcn_idle_work_handler(), would close this race.<br>
<br>
[ ... ]<br>
<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; /* cmd fence buffer */<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; cmd_ring_ctrl-&gt;fence_gpu_addr =3D base_gp=
u + offsets-&gt;cmd_fence_buf_off;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; cmd_ring_ctrl-&gt;fence_cpu_addr =3D base_cp=
u + offsets-&gt;cmd_fence_buf_off;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; WRITE_ONCE(*(u64 *)cmd_ring_ctrl-&gt;fence_c=
pu_addr, 0);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; cmd_ring_ctrl-&gt;fence_seq =3D 0;<br>
<br>
[Severity: Low]<br>
Is this raw 64-bit store to cmd_ring_ctrl-&gt;fence_cpu_addr safe outside<b=
r>
drm_dev_enter()/drm_dev_exit() and without an I/O accessor?<br>
<br>
context.vcpu_bo is allocated in VRAM when available, so amdgpu_nve_sw_init(=
)<br>
just zeroed the whole buffer with memset_io() inside drm_dev_enter() before=
<br>
calling amdgpu_nve_update_addr(), making this store redundant as well as<br=
>
unguarded against hot-unplug or strict-IOMEM ordering.&nbsp; Also, the mems=
et_io()<br>
calls in amdgpu_nve_resume() and amdgpu_nve_sw_init() pass plain void *<br>
context.cpu_addr without an __iomem annotation.<br>
<br>
[ ... ]<br>
<br>
&gt; +err_free_bo:<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; amdgpu_bo_free_kernel(&amp;adev-&gt;nve.inst=
[i].post_load_mem.vcpu_bo,<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp; &amp;adev-&gt;nve.inst[i].post_load_mem.gpu_addr,<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp; &amp;adev-&gt;nve.inst[i].post_load_mem.cpu_addr);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; amdgpu_bo_free_kernel(&amp;adev-&gt;nve.inst=
[i].context.vcpu_bo,<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp; &amp;adev-&gt;nve.inst[i].context.gpu_addr,<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp; &amp;adev-&gt;nve.inst[i].context.cpu_addr);<br>
&gt; +err_free_log:<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; amdgpu_nve_fwlog_fini(&amp;adev-&gt;nve.inst=
[i]);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; mutex_destroy(&amp;adev-&gt;nve.inst[i].fw_l=
og.lock);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; return r;<br>
&gt; +}<br>
<br>
[Severity: Medium]<br>
Does adev-&gt;nve.fw leak if driver initialization fails after<br>
amdgpu_nve_early_init() succeeds and before NVE sw_init completes?<br>
<br>
amdgpu_nve_early_init() requests the firmware into adev-&gt;nve.fw for inst=
ance<br>
0, and the only amdgpu_ucode_release(&amp;adev-&gt;nve.fw) call is in<br>
amdgpu_nve_sw_fini().&nbsp; Because amdgpu_device_ip_fini() skips sw_fini()=
 when<br>
status.sw is false, any failure in amdgpu_nve_sw_init() or in another IP<br=
>
block's init before NVE sw_init succeeds leaks the loaded firmware image.<b=
r>
<br>
&gt; +int amdgpu_nve_sw_fini(struct amdgpu_device *adev, int i)<br>
&gt; +{<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; int j;<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; /* Never called in a reset. */<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; cancel_delayed_work_sync(&amp;adev-&gt;nve.i=
nst[i].idle_work);<br>
<br>
[Severity: Medium]<br>
Is cancelling idle_work synchronously only in amdgpu_nve_sw_fini() too late=
<br>
during device unload or PCI removal?<br>
<br>
amdgpu_device_ip_fini_early() tears down the SMU via<br>
amdgpu_device_smu_fini_early() before running IP hw_fini callbacks, and<br>
sw_fini() does not run until amdgpu_driver_release_kms() after the last DRM=
<br>
file descriptor closes and MMIO/PCI have been torn down.&nbsp; Without an<b=
r>
early_fini callback to call cancel_delayed_work_sync() (matching<br>
amdgpu_vcn_early_fini()), an armed idle_work can invoke set_power or<br>
set_pg_state() against a shut-down SMU or unmapped hardware.<br>
<br>
[ ... ]<br>
<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; /* Page is shared with FW; snapshot and vali=
date before use. */<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; depth&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; =3D READ=
_ONCE(ctl-&gt;depth);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; entry_size =3D READ_ONCE(ctl-&gt;entry_size)=
;<br>
<br>
[ ... ]<br>
<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; write_idx =3D READ_ONCE(ctl-&gt;wptr);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; /* Pair with FW writes to slot data + counts=
 before it advances wptr. */<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; dma_rmb();<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; read_idx =3D sub-&gt;rptr;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; if (read_idx &gt;=3D depth || write_idx &gt;=
=3D depth)<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; return -EIO;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; if (read_idx =3D=3D write_idx)<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; return 0;<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; while (read_idx !=3D write_idx) {<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; unsigned int n =3D READ_ONCE(counts[read_idx]);<br>
<br>
[Severity: Low]<br>
Should these reads from the VRAM-backed firmware log BO use I/O and<br>
little-endian accessors instead of plain host-endian READ_ONCE()?<br>
<br>
struct amdgpu_nve_fw_log uses host-endian uint32_t fields, and<br>
amdgpu_nve_fwlog_fetch() reads ctl-&gt;depth, ctl-&gt;entry_size, ctl-&gt;w=
ptr, and<br>
counts[read_idx] directly from the same VRAM BO where memcpy_fromio() is<br=
>
used.&nbsp; On big-endian hosts, reading byte-swapped values causes -EIO or=
<br>
clamps small message lengths to entry_size, returning trailing VRAM bytes t=
o<br>
userspace.<br>
<br>
[ ... ]<br>
<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; PM_RUNTIME_ACQUIRE_IF_ENABLED_AUTOSUSPEND(in=
st-&gt;adev-&gt;dev, pm);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; r =3D PM_RUNTIME_ACQUIRE_ERR(&amp;pm);<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; if (r)<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; return r;<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; guard(mutex)(&amp;sub-&gt;read_lock);<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; if (!drm_dev_enter(adev_to_drm(inst-&gt;adev=
), &amp;idx))<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; return -ENODEV;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; total =3D amdgpu_nve_fwlog_fetch(inst, fwlog=
_file-&gt;type, sub-&gt;bounce,<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;=
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; min_t(si=
ze_t, size, AMDGPU_NVE_FW_LOG_SIZE));<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; drm_dev_exit(idx);<br>
<br>
[Severity: Medium]<br>
Can amdgpu_debugfs_nve_fwlog_read() read BAR0 VRAM during a full GPU ASIC<b=
r>
reset?<br>
<br>
drm_dev_enter() only guards against hot-unplug, and amdgpu_nve_fwlog_fetch(=
)<br>
only takes inst-&gt;fw_log.lock, which GPU recovery does not acquire until<=
br>
resume reinitializes NVE.&nbsp; Without holding inst-&gt;adev-&gt;reset_dom=
ain-&gt;sem for<br>
read around amdgpu_nve_fwlog_fetch(), a concurrent debugfs read can issue<b=
r>
PCIe BAR0 reads while the ASIC is resetting.<br>
<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; if (total &lt;=3D 0)<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; return total;<br>
&gt; +<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; if (copy_to_user(buf, sub-&gt;bounce, total)=
)<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; return -EFAULT;<br>
<br>
[Severity: Low]<br>
Does a failing copy_to_user() permanently discard the firmware log entries<=
br>
just fetched?<br>
<br>
amdgpu_nve_fwlog_fetch() advances sub-&gt;rptr before returning, so returni=
ng<br>
-EFAULT here drops those unread entries instead of leaving sub-&gt;rptr<br>
unchanged until the copy succeeds.<br>
<br>
&gt; diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c b/drivers/gpu/drm=
/amd/amdgpu/amdgpu_psp.c<br>
&gt; index 2e97a69bb00e5..91d80f38ec1fd 100644<br>
&gt; --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c<br>
&gt; +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c<br>
&gt; @@ -3869,6 +3869,12 @@ int amdgpu_psp_get_fw_type(struct amdgpu_firmwa=
re_info *ucode,<br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; case AMDGPU_UCODE_ID_MP5:<br=
>
&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp; *type =3D GFX_FW_TYPE_MP5;<br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp; break;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; case AMDGPU_UCODE_ID_NVE:<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; *type =3D GFX_FW_TYPE_NVE_UCODE;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; break;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp; case AMDGPU_UCODE_ID_NVE_POST_LOAD:<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; *type =3D GFX_FW_TYPE_NVE_POST_LOAD;<br>
&gt; +&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp; break;<br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; case AMDGPU_UCODE_ID_MAXIMUM=
:<br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; default:<br>
&gt;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp=
;&nbsp;&nbsp;&nbsp; return -EINVAL;<br>
<br>
[Severity: Medium]<br>
Should psp_v15_0_3_get_fw_type() also map AMDGPU_UCODE_ID_NVE and<br>
AMDGPU_UCODE_ID_NVE_POST_LOAD?<br>
<br>
psp_get_fw_type() dispatches exclusively to psp-&gt;funcs-&gt;get_fw_type()=
 when<br>
set without falling back to amdgpu_psp_get_fw_type().&nbsp; Because<br>
psp_v15_0_3_funcs overrides .get_fw_type with psp_v15_0_3_get_fw_type(),<br=
>
loading NVE firmware on an MP0 15.0.3 ASIC will fail with -EINVAL.<br>
<br>
&gt; diff --git a/include/uapi/drm/amdgpu_drm.h b/include/uapi/drm/amdgpu_d=
rm.h<br>
&gt; index 894fca0a79cc9..002d85db0258a 100644<br>
&gt; --- a/include/uapi/drm/amdgpu_drm.h<br>
&gt; +++ b/include/uapi/drm/amdgpu_drm.h<br>
&gt; @@ -959,7 +959,15 @@ struct drm_amdgpu_gem_va {<br>
&gt;&nbsp; #define AMDGPU_HW_IP_VCN_ENC&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 7<br>
&gt;&nbsp; #define AMDGPU_HW_IP_VCN_JPEG&nbsp;&nbsp;&nbsp;&nbsp; 8<br>
&gt;&nbsp; #define AMDGPU_HW_IP_VPE&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbs=
p;&nbsp;&nbsp; 9<br>
&gt; -#define AMDGPU_HW_IP_NUM&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp; 10<br>
&gt; +#define AMDGPU_HW_IP_NVE&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp; 10<br>
&gt; +#define AMDGPU_HW_IP_NVE_DEC&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; AMDGPU_HW_=
IP_NVE<br>
&gt; +#define AMDGPU_HW_IP_NVE_JPEG&nbsp;&nbsp;&nbsp;&nbsp; 11<br>
&gt; +#define AMDGPU_HW_IP_NVE_ENC&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 12<br>
&gt; +#define AMDGPU_HW_IP_NVE_VPP&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 13<br>
&gt; +#define AMDGPU_HW_IP_NVE_AES_0&nbsp;&nbsp;&nbsp; 14<br>
&gt; +#define AMDGPU_HW_IP_NVE_AES_1&nbsp;&nbsp;&nbsp; 15<br>
&gt; +#define AMDGPU_HW_IP_NVE_VPP_ML&nbsp;&nbsp; 16<br>
&gt; +#define AMDGPU_HW_IP_NUM&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nb=
sp;&nbsp; 17<br>
<br>
[Severity: Medium]<br>
Does bumping AMDGPU_HW_IP_NUM from 10 to 17 push the physically contiguous<=
br>
kzalloc_obj(*xcp_mgr) in amdgpu_xcp_mgr_init() to an order-6 allocation?<br=
>
<br>
struct amdgpu_xcp embeds gpu_sched[AMDGPU_HW_IP_NUM][AMDGPU_RING_PRIO_MAX] =
by<br>
value and struct amdgpu_xcp_mgr embeds eight of them, growing xcp_mgr from<=
br>
about 127 KiB (order-5) to about 215 KiB (order-6, 256 KiB).&nbsp; That inc=
reases<br>
compaction stalls and -ENOMEM probe failures on fragmented multi-GPU system=
s;<br>
switching amdgpu_xcp_mgr_init() and amdgpu_device_fini_sw() to<br>
kvzalloc_obj()/kvfree() would avoid requiring physically contiguous pages.<=
br>
<br>
[Severity: Medium]<br>
Does expanding AMDGPU_HW_IP_NUM to 17 also double the slab footprint of<br>
struct amdgpu_ctx and add 28 unconditional atomic64_add() RMWs to<br>
amdgpu_ctx_fini()?<br>
<br>
Growing entities[AMDGPU_HW_IP_NUM][AMDGPU_MAX_ENTITY_NUM] pushes struct<br>
amdgpu_ctx from 384 bytes (kmalloc-512) to 608 bytes (kmalloc-1k) for every=
<br>
DRM context across all AMD GPUs, and amdgpu_ctx_fini() executes<br>
atomic64_add() on mgr-&gt;time_spend[i] for every slot even when<br>
ctx-&gt;entities[i][j] is NULL.<br>
<br>
-- <br>
Sashiko AI review &middot; <a href=3D"https://sashiko.dev/#/patchset/202612=
10192156.2354487-1-ruijing.dong@amd.com?part=3D4">
https://sashiko.dev/#/patchset/20261210192156.2354487-1-ruijing.dong@amd.co=
m?part=3D4</a><o:p></o:p></span></p>
</div>
</body>
</html>

--_000_MN0PR12MB597819CE0F892B14C124927595532MN0PR12MB5978namp_--
