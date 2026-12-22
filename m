Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E51A606A68A
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 04:20:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ggt24JJV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1E99F10E02F;
	Tue, 22 Dec 2026 04:20:50 +0000 (UTC)
Received: from SA9PR02CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11013019.outbound.protection.outlook.com
 [40.93.196.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CC0B510E34F
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 04:20:43 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Uxw8+brPZlzqdGC42E3aqP7NzeDiK0kdPqmV2LZflpxIVIilYuQ9j6fsF/IPbLEnGx3m7FiXyN1FFXilClNOYZF6wbgVJMMBWr/IedNdR9xMsvOg1IqrQTHiS6/xrL59Pfrlqqs5b38QKXnB/tnmsJSmr/KIAW/tjVhK4qtZyxl8XgHv/ZNC3pOqZFOBZjl12uKJ9DFWvAzgp7KwhJ2hCTi2ZV3pZ/d1T9SajV8GQBWQlrrWSc5KpQz+0+JHM8FFsHZ9OHgbZ9DvYU8ow2ltqYe3JfWC8rxnCQNYZ9B840UGTOZ1LLzpcBCx1H2fvgPOy3Bfwkz6w4Ro8alPXwSL1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NcLFh6GULB2+bgffceefOT+0OBLi+b47c63O5cNth9k=;
 b=jCDFlymt5OEBAb7WQ+n938flYIJ/6tExOpDWSdu1HK8xPs2Zq9izPlf8Zco8P3IIOfQuWs9Z+yDWlje38xEMVcd9pZE5rzO0j8Wik2kteqO5iG+IQ7+s7HIpHitn8V5vx3z7uHTlMQdgJOVUwjgntuFOqzsqxEIYylqdCF6s25GUk5ZpbX/zcRdja+S1NiRaPoFuRfdwwoi10Zw8jads7aH7i/jQyQKjT15GdJibLDoQaa8lBfDdj/GAaRMu9GO4RtGfMBCP43FRsRWtsV4UzK4XlmrgQRl/4MXj0fK8Ii/+hiNIJ4k70TN47GBbWG7WtABeVxX5fBcnMrih5TurSA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NcLFh6GULB2+bgffceefOT+0OBLi+b47c63O5cNth9k=;
 b=ggt24JJV67Ol4FK9NMG/v2ANZDki0NvurPd5Oqxlt+YnzjVqXceW9S1Cj2budc5BcJsCfq1QD0K+tPwLja2QWREtkk8g8wTcTuKKQzd63fh52PfQPL7a4SQRWOrfkBqCA9JADjR5XwVHgFcSOE5zwDpgxL+cCWZlRoaSoipNTpQ=
Received: from CH8PR12MB918461.namprd12.prod.outlook.com
 (2603:10b6:610:704::16) by SA1PR12MB8987.namprd12.prod.outlook.com
 (2603:10b6:806:386::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 04:20:41 +0000
Received: from CH8PR12MB918461.namprd12.prod.outlook.com
 ([fe80::3753:be46:9d1f:3fa2]) by CH8PR12MB918461.namprd12.prod.outlook.com
 ([fe80::3753:be46:9d1f:3fa2%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 04:20:40 +0000
From: "Kasiviswanathan, Harish" <Harish.Kasiviswanathan@amd.com>
To: "Vallem, Praneeth" <Praneeth.Vallem@amd.com>,
 "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
CC: "Kuehling, Felix" <Felix.Kuehling@amd.com>, "Deucher, Alexander"
 <Alexander.Deucher@amd.com>, "Koenig, Christian" <Christian.Koenig@amd.com>,
 "Yang, Philip" <Philip.Yang@amd.com>, "Averineni, Sai Ankith"
 <SaiAnkith.Averineni@amd.com>
Subject: Re: [PATCH v4 2/5] drm/amdkfd: reject devices without a VM in the map
 and unmap ioctls
Thread-Topic: [PATCH v4 2/5] drm/amdkfd: reject devices without a VM in the
 map and unmap ioctls
Thread-Index: AQHdiyj+mQxudoaawkGp7nHCMwkA3rdogEMN
Date: Tue, 22 Dec 2026 04:20:40 +0000
Message-ID: <CH8PR12MB9184614FB4E72FB9687A8087E58C58A@CH8PR12MB918461.namprd12.prod.outlook.com>
References: <cover.1797143530.git.praneeth.vallem@amd.com>
 <1a4a0f57b9c49eef64c689004520c100151a70bc.1797143530.git.praneeth.vallem@amd.com>
In-Reply-To: <1a4a0f57b9c49eef64c689004520c100151a70bc.1797143530.git.praneeth.vallem@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-22T04:20:41.189Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD
 General; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=1;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard; 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH8PR12MB918461:EE_|SA1PR12MB8987:EE_
x-ms-office365-filtering-correlation-id: 19b0b47b-55a1-4b03-4ae8-08df5fe2f045
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|56012099006|11063799006|4143699003|5023799004|38070700021|18002099003|22082099003|261026121527099003|261026140227099003|261021123027099003|261028144727099003|261022105027099003|261022075727099003|261102123227099003|261021121427099003|261009223027099003|10067099003;
x-microsoft-antispam-message-info: G4M5Fna04mxU7+dwKorBUqu0YRAykC+eIO2HhzNdyzCw4rO+59fRQZytELWGhZJGsY9ZHwLBnhRjtYqhsXuwYONx4DOVwa2hrIE0qAhKL/k7fItPYIJktA5/opSQL4UZLKt/u7LRroyuFSNNfpZujwZrvwJgsSOSDoxp4etN49WctmaI5thhUbLe5E2jfYbBrWMZKZN2IQUFAl5O1efrrhKo45zbXd8IcQ/8lPkpVUiS7UJZJWpiZlbXR2DlUAHmXm3wEwi3tYuy6Ua/I6ATE9rxsNjPrPTAwx8l/3mS4Edy15Y91TRZMkQehrYkX4Vgr+OyCsfOUaypcxNSewIk3rX3omuaO0IuGRTV3uYb0QD5vih+LrWTz9kwk70K7YRBrdFmja1lU7g9zD4u/x2/FS+37CVrZWVkgWjcEP53NA0iFJpXM9xSsV8NF9mRwUnPit2pfgXZ2hvWdHL4VGn1Lhmqw3l8TOobs26LpdDFSXzaO20XN/XiGKjgXlaUzZ4GjwZv9/wzHRNSgjGrNZcI3dOl5S34sOI6qGW56wJ4a1LMlHaM4WYrp+eiw4wHq2NMqaGP7TJ74s9/IhDCzNPblZwIIWw2i3FSU7LVTcbqjSE//ZVpFHssSefP8Lyg1twyiM6w1GTobXptaz0A3V5NL0VQtsKPdSuZqy97Gg0HHZXMH0zkCzcB3pzq/DUft+BfAW4xhcos0/WzscpU0Zw2vmiVlRUayq3w6tmEt9hREMo=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH8PR12MB918461.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(56012099006)(11063799006)(4143699003)(5023799004)(38070700021)(18002099003)(22082099003)(261026121527099003)(261026140227099003)(261021123027099003)(261028144727099003)(261022105027099003)(261022075727099003)(261102123227099003)(261021121427099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?fXPae9IMGALu7Ml+RTQB1xd7zmN13ET6hlRTaECbfy1BKkzPtyFScZxW0O?=
 =?iso-8859-1?Q?5gOfCuPA/PKQc3ZZeQSvrvOMY5NOaQnjGFReq/MvVQ0OSpElITT2L3VPrq?=
 =?iso-8859-1?Q?jcpQFnIUT8gnTJnFUmJyosWQHBMJrwhZgCPzNc1ylqdxhTHWHFSoUFPNEU?=
 =?iso-8859-1?Q?u0SfeiSOuhU6UpOx2UADAbjD9neDz/DTfeVyKFG4P6V1Q+yTs2Jtc9qgRo?=
 =?iso-8859-1?Q?oNq0MLW2rq+v277xMKxoVCrP5BJLqSzAiizq+v0nQTfEyY493/9K/B4kzZ?=
 =?iso-8859-1?Q?/g7Rv6NoEJtccBwPBjxpuJ49ARPr1g310flKixrvHbxM/2ALTvgtAR/iWx?=
 =?iso-8859-1?Q?9GmDDAqQBVPhJBUVs6aZ++UjLmKQonrzUduIUV1d+bNuv8Q21yqSXZ/stm?=
 =?iso-8859-1?Q?CUlm/NVj8LmGKXD1uIOzWmDOrB2SwatTe3urwru3PrBbvNRbyfjuZhymOk?=
 =?iso-8859-1?Q?Mp+4f6peP0zkVoA5Y+Om3kbcwJHh2HKEaaGn+fy4cqch6l/I20e9ejC+IG?=
 =?iso-8859-1?Q?AKL+eOYGBvUCQWeeTjNMrngWwqCFfzcYBKEV+9neSVqCXFZrnA++K74iDn?=
 =?iso-8859-1?Q?VMtHiVtwpg5xFzQKAbUJichGFMAW0gg+A1RmjnJX+7W7I0HLEm/p/T5Z71?=
 =?iso-8859-1?Q?A9Tq8lbuEBRpucw0NvwJ2n0i0NUrLgiYFJrMeXeYUb8RqYmViI7zOe0fd3?=
 =?iso-8859-1?Q?VViwJ+DaXjBvaSgtmuqqTS/IkUP6ui4hIM7TK1MbMQcovj8flbHMy/pz6h?=
 =?iso-8859-1?Q?EIBQ7IeV+9yLyoD6tPPCjjB6EmG9+81LNt83VhMzO8kr8/9rflIRxImUwq?=
 =?iso-8859-1?Q?r/HeMHbg+SFe+0m2OgZnF1IejY3FSo7u6laSCXYJzNvJLaMHCXOmHgWbkQ?=
 =?iso-8859-1?Q?YedadK1jg/rwXKis31bbZwcsxw6XBMJVtGqD4qYC+uAQhHOIUX2FWfJnUd?=
 =?iso-8859-1?Q?AbcvqzsLNtwWBqoifwfYpXMaVYMDOgfLOQlvxrSj3NEJ439R8Vztn+vg4Y?=
 =?iso-8859-1?Q?vBDmETT9t4kz2cBukMWO4f908RnUJ9MZqgstx9UzdeD+e3UuWk2NgXc39J?=
 =?iso-8859-1?Q?8EpGq6XIoBo0cGMvz37a37IlPtnGedSQv8fv07PRSTpY7uVkLRRd/Vvd4G?=
 =?iso-8859-1?Q?O/r2hWjOxFrsYwQ/sPAQ+YT6nvKPQY7rW0lMrn8qFG/7a4w57z7f+fxAJ+?=
 =?iso-8859-1?Q?230H+WzwA+JKKmk2PHlYapTTcbHCy/BYW95SfvZd3b+GiaO78fBjrxrKIU?=
 =?iso-8859-1?Q?LITjKrLiO1OhYV6ODtf+/BHbuUiwp8taBTKbK+2FfiWUULe7IrZP1NsYKJ?=
 =?iso-8859-1?Q?VsCREf+BH3KMpOgBQFaZo68jNtAIzKrnTkr2PuIYpuXWptCWMU2V9/WNL/?=
 =?iso-8859-1?Q?RUemRooXuLeqHO23hdlibjIcnzND9dpgmiWw0XIA7XsiLHnriHcIkEG3Af?=
 =?iso-8859-1?Q?AvM29hPMYS6AsgeQtda3uM0htIvtO8u9CDT2ATEQobrXGtm1QcQWXt9iQh?=
 =?iso-8859-1?Q?rzi5alHF13gigVfGVlcFKX0QHvXRnUDSiZrIcgvzBbSCsVZx+7NLkJL95G?=
 =?iso-8859-1?Q?EAgdgaRlG4Oe0V+Dw/7UxLvdAcFdFIqGLFRCQAYwmc9iW0YfsFs1p8j6no?=
 =?iso-8859-1?Q?EUCIBYYLrcNP7EbGlOTrt0NzWlns+ZLEGszod4B9fcVp0MFsk5nWy0L++G?=
 =?iso-8859-1?Q?oVzz0+0rEKNVuvVp7wLOqU03l/YBprv1VORHQiBWYGL+VHd1lUeyNN7Rvo?=
 =?iso-8859-1?Q?RIGms5+Ag6qxWt1GxXGKM0NAwjonXiZZS+uwY+VAkkTC951hsT5NFf1Qe1?=
 =?iso-8859-1?Q?wN+jXtm6Ew=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH8PR12MB918461.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 19b0b47b-55a1-4b03-4ae8-08df5fe2f045
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 04:20:40.8024 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 2jWeyl988MFvlDtOqT9X9NaMg7DV54Ibo8k/tzrk7XHi3Cctk+y2LV3TEkg8/APFui2Qccwo6/qWGvmJdoaSiw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB8987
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Harish Kasiviswanathan <Harish.Kasiviswanathan@amd.com>=0A=
=0A=
=0A=
=0A=
=0A=
=0A=
=0A=
________________________________________=0A=
From: amd-gfx <amd-gfx-bounces@lists.freedesktop.org> on behalf of Vallem, =
Praneeth <Praneeth.Vallem@amd.com>=0A=
Sent: Sunday, December 13, 2026 12:40 PM=0A=
To: amd-gfx@lists.freedesktop.org <amd-gfx@lists.freedesktop.org>=0A=
Cc: Kuehling, Felix <Felix.Kuehling@amd.com>; Deucher, Alexander <Alexander=
.Deucher@amd.com>; Koenig, Christian <Christian.Koenig@amd.com>; Yang, Phil=
ip <Philip.Yang@amd.com>; Averineni, Sai Ankith <SaiAnkith.Averineni@amd.co=
m>=0A=
Subject: [PATCH v4 2/5] drm/amdkfd: reject devices without a VM in the map =
and unmap ioctls=0A=
=0A=
=0A=
A process has a process-device for every GPU it can see, but that=0A=
=0A=
device's drm_priv stays NULL until the process calls=0A=
=0A=
AMDKFD_IOC_ACQUIRE_VM on it. kfd_ioctl_map_memory_to_gpu() and=0A=
=0A=
kfd_ioctl_unmap_memory_from_gpu() only check that each device ID=0A=
=0A=
resolves, and then use drm_priv:=0A=
=0A=
=0A=
=0A=
- the unmap loop passes it to amdgpu_amdkfd_gpuvm_unmap_memory_from_gpu()=
=0A=
=0A=
=A0 without binding the device, so nothing checks for a VM;=0A=
=0A=
- the map loop binds the device, and kfd_bind_process_to_device()=0A=
=0A=
=A0 returns -ENODEV without a VM, but only for the entries at or after=0A=
=0A=
=A0 n_success;=0A=
=0A=
- the flush loop after each of them runs over every entry, including=0A=
=0A=
=A0 those below n_success: MAP calls kfd_flush_tlb() and UNMAP calls=0A=
=0A=
=A0 kfd_flush_tlb() and amdgpu_amdkfd_gpuvm_dmaunmap_mem(), which=0A=
=0A=
=A0 dereference drm_priv_to_vm(drm_priv).=0A=
=0A=
=0A=
=0A=
Any process that can open /dev/kfd and a render node can oops the=0A=
=0A=
kernel this way. A reproducer that allocates a buffer on one GPU and=0A=
=0A=
passes the ID of a second GPU, on which it never acquired a VM, gives=0A=
=0A=
for UNMAP with n_success =3D 0:=0A=
=0A=
=0A=
=0A=
=A0 BUG: kernel NULL pointer dereference, address: 0000000000000088=0A=
=0A=
=A0 RIP: 0010:amdgpu_amdkfd_gpuvm_unmap_memory_from_gpu+0x1a/0x170 [amdgpu]=
=0A=
=0A=
=0A=
=0A=
and for MAP with n_devices =3D n_success =3D 1:=0A=
=0A=
=0A=
=0A=
=A0 BUG: kernel NULL pointer dereference, address: 0000000000000088=0A=
=0A=
=A0 RIP: 0010:kfd_ioctl_map_memory_to_gpu+0x286/0x370 [amdgpu]=0A=
=0A=
=0A=
=0A=
Fail both calls with -ENODEV when a device in the array has no VM, in=0A=
=0A=
the first pass that already looks up every ID, so that no device is=0A=
=0A=
mapped or unmapped and n_success is left as passed in. MAP already=0A=
=0A=
returned -ENODEV for such a device at or after n_success, but only after=0A=
=0A=
mapping the devices before it, so both ioctls now report it the same way=0A=
=0A=
wherever it is in the array.=0A=
=0A=
=0A=
=0A=
Fixes: 5ec7e02854b3 ("drm/amdkfd: Add ioctls for GPUVM memory management")=
=0A=
=0A=
Fixes: bffa91dadf59 ("drm/amdkfd: start using tlb_seq from the VM subsystem=
")=0A=
=0A=
Co-developed-by: Sai Ankith Averineni <SaiAnkith.Averineni@amd.com>=0A=
=0A=
Signed-off-by: Sai Ankith Averineni <SaiAnkith.Averineni@amd.com>=0A=
=0A=
Signed-off-by: Praneeth Vallem <praneeth.vallem@amd.com>=0A=
=0A=
---=0A=
=0A=
=A0drivers/gpu/drm/amd/amdkfd/kfd_chardev.c | 12 +++++++++---=0A=
=0A=
=A01 file changed, 9 insertions(+), 3 deletions(-)=0A=
=0A=
=0A=
=0A=
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c b/drivers/gpu/drm/amd=
/amdkfd/kfd_chardev.c=0A=
=0A=
index 34126b50eca4..2adbc827268b 100644=0A=
=0A=
--- a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c=0A=
=0A=
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c=0A=
=0A=
@@ -1333,9 +1333,10 @@ static int kfd_ioctl_free_memory_of_gpu(struct file =
*filep,=0A=
=0A=
=A0}=0A=
=0A=
=A0=0A=
=0A=
=A0/*=0A=
=0A=
- * Check every device ID in the array before the map/unmap loop changes an=
y=0A=
=0A=
- * device: a call that fails part-way would skip the sync and TLB flush fo=
r=0A=
=0A=
- * the devices already done, and the flush loop walks the whole array.=0A=
=0A=
+ * Check every device in the array, and that it has a VM, before the=0A=
=0A=
+ * map/unmap loop changes any device: a call that fails part-way would ski=
p=0A=
=0A=
+ * the sync and TLB flush for the devices already done, and the flush loop=
s=0A=
=0A=
+ * walk the whole array and use the VM of every device.=0A=
=0A=
=A0 */=0A=
=0A=
=A0static int kfd_check_devices(struct kfd_process *p, const u32 *devices_a=
rr,=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0 u32 n_devices)=0A=
=0A=
@@ -1350,6 +1351,11 @@ static int kfd_check_devices(struct kfd_process *p, =
const u32 *devices_arr,=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0 devices_arr[i]);=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 re=
turn -EINVAL;=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 }=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 if (!pdd->drm_priv) {=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 pr_debu=
g("GPU 0x%x has no VM acquired\n",=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0 devices_arr[i]);=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 return =
-ENODEV;=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 }=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0 }=0A=
=0A=
=A0=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0 return 0;=0A=
=0A=
--=0A=
=0A=
2.43.0=0A=
=0A=
=0A=
=0A=
