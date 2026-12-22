Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D92D8606A688
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 04:16:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=W7kKPNUV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6C29810E1C2;
	Tue, 22 Dec 2026 04:16:06 +0000 (UTC)
Received: from DM5PR21CU001.outbound.protection.outlook.com
 (mail-centralusazon11011048.outbound.protection.outlook.com [52.101.62.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3FA0810E23A
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 04:16:00 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EzRgrLyUFQHUWAvPyXdCBc6tiHkcicgsUVezg0Pgk/Et94OkXmNkASQ2cG7HpWDtJM9GVlXJRkW+RMHltCCT9s4hBw9ztuQqk9zEUjNqKE+Ow47JaMJg0GHBoBYS3r0lVrrLoHKjT+5vFxJSvXQOaIlPD+/rl+Wc41K/g30q6d/e3dCDzIXr4gCkuKc5kxuMtfX9cChA/2/xuE24xR39SbvgHnjPsEBcNTSpy8DWQsounPwomx1lXr6Gj6uvvQZmwcYXcPinOZOH2caJW7xNj/JNBo35jeAZZoI5lf3jcHDD1ono8EYjTi44scdRTN1o5gr/j8UdG33Yjhx9AmbL6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=I5tniPfdDgLZswHqdbyQI66Qz2c0p0xf8z1jWw0NnaU=;
 b=LlYk/vnXS9TBx4gExzVY9tU1ba988LdydGOQkGWJmGkSI9p7TTwdefBtm6v+zW6Le4qJEEzIocyUazI4co51H1fezUdXJJcfmRqbdTIp5nMcXkW+Gu6L/m1wR09oIUitgJsURiQRmElHZnfe5RBzFs8NAf5p+HXCV/nXwGQvF4Az71PgiNRGX04Xjb+muDgqi8puzYVZOz+BQlrqR784HF1869g6QDIC6lkg/uqKdBeg3siyE+lIyipPxFc3iuMaIuDW5dcoPPsu9YqtO7ns6JusGd42+hywr2O6TsvCZYPDWzWq7zODkbP4qG4E+i/ll80SykAym4YParsilBIqKg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=I5tniPfdDgLZswHqdbyQI66Qz2c0p0xf8z1jWw0NnaU=;
 b=W7kKPNUVZjeFBTbjaHOMuDXN+Vsi04dPoBCa3ahdaqZB0ZgicoxH9eeK7V7qxq7of9Ggh+gQOg9c5SJAvd41aSoUA9i+fs2gUsS+VEekVpHYrDkT+e/qgYi/i8osTnxmriBZEivupz3XR+xU6KbTxNOmWZG3XlmPGaFHcxdPHuM=
Received: from CH8PR12MB918461.namprd12.prod.outlook.com
 (2603:10b6:610:704::16) by SA1PR12MB8987.namprd12.prod.outlook.com
 (2603:10b6:806:386::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 04:15:57 +0000
Received: from CH8PR12MB918461.namprd12.prod.outlook.com
 ([fe80::3753:be46:9d1f:3fa2]) by CH8PR12MB918461.namprd12.prod.outlook.com
 ([fe80::3753:be46:9d1f:3fa2%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 04:15:57 +0000
From: "Kasiviswanathan, Harish" <Harish.Kasiviswanathan@amd.com>
To: "Vallem, Praneeth" <Praneeth.Vallem@amd.com>,
 "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
CC: "Kuehling, Felix" <Felix.Kuehling@amd.com>, "Deucher, Alexander"
 <Alexander.Deucher@amd.com>, "Koenig, Christian" <Christian.Koenig@amd.com>,
 "Yang, Philip" <Philip.Yang@amd.com>, "Averineni, Sai Ankith"
 <SaiAnkith.Averineni@amd.com>
Subject: Re: [PATCH v4 1/5] drm/amdkfd: check every device ID in the map and
 unmap ioctls
Thread-Topic: [PATCH v4 1/5] drm/amdkfd: check every device ID in the map and
 unmap ioctls
Thread-Index: AQHdiyj+WXHjxWEY7kCP2cYDG50gtbdofab1
Date: Tue, 22 Dec 2026 04:15:56 +0000
Message-ID: <CH8PR12MB918461F9F20FC6F2222C6B5BCD8C58A@CH8PR12MB918461.namprd12.prod.outlook.com>
References: <cover.1797143530.git.praneeth.vallem@amd.com>
 <3e91744e1f50683bd8ad0ea152ee33d4d24a1921.1797143530.git.praneeth.vallem@amd.com>
In-Reply-To: <3e91744e1f50683bd8ad0ea152ee33d4d24a1921.1797143530.git.praneeth.vallem@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-22T04:15:57.276Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD
 General; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=1;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard; 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH8PR12MB918461:EE_|SA1PR12MB8987:EE_
x-ms-office365-filtering-correlation-id: 0977e9c2-cf5b-4099-59a0-08df5fe24712
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|56012099006|11063799006|4143699003|5023799004|38070700021|18002099003|22082099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261022075727099003|261021135927099003|261102123227099003|261021121427099003|261009223027099003|10067099003;
x-microsoft-antispam-message-info: tK699LUBFF7gMAMjKFi3SrK6DctnsMgQPfbqW99cdkVAw3gQw6eA/QbxbPt8ZXmO5h45C95Ka/eshsikc+ggI85o429vqzOAMlkhfCFG2dpH8wKW2VVSxajkrdAlJobSZR5+z+TWughJpvScue+8OSk/3kSdxudVbRafHFN6FHcv4q525MBa9yR2rtINppu7pXPtM3iAJ3fyJ/nWIidlZH4OK0T71eq341tNc6fkGu/jFr1ns6D+Z8KQPi71fUjqDaLDh7X5eiJHzSIHJ6JGlV+sVVYeap+SIp67qUFqvTPQAJywg3OmzUq6h4ePmZOnNO13mftyGEapDQnho414iCCnph74obpTX3k5sOl0U1EeNVEc5FKpxPflnXk5NVPJZ3PfZim8sv+hTJlJ3xZcHCReu21ANDu2MB7kZYoiW1pOYGto5y+Yzc8LSTtI9ryd9BxCIociUOF9BKr7inCS6+6c9iUvw3N1E4UPwZHKYApHyWU25yVQZF9fHx//OpaxI8H3uvlSfOs9N4lUAygPpUN2BiLlJy+d1okAwPUR+aCZOgVwG3z+UzbIOvPJDpPC3C2RdBsk9InAmJ8ez/YRt1B7MhrCiYbMendbCiNjPI2p6WysjkB0JRifbDKQ44mZqjP6FYOEIQC8emDf3TPyj8GpXmhxysPdOxP3hiy+ulKpz+DA1FUNWcL6hWtRPL4UCcBbnMsmgHLBzdEx4vrfMuKVX0dp2+AUl+ByOeF7eiM=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH8PR12MB918461.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(56012099006)(11063799006)(4143699003)(5023799004)(38070700021)(18002099003)(22082099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021135927099003)(261102123227099003)(261021121427099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?RSHWMAnM192F0MAaltoEvmCCB+aNPTp0QEgl8mveLz7tjoNWUcaneh/YP6?=
 =?iso-8859-1?Q?/rCavyrx8gxaAyHkkwplnD/7ym1Yhi3thSCiuNWNKk9e1vWDRqOBvpF86Y?=
 =?iso-8859-1?Q?8R7262JoPnDvjuj6jyDcqfiiU5AtWVcWp2BDhTsE5TtZIIB0HG2Stdky7H?=
 =?iso-8859-1?Q?J9hq9+c8o21saCzXNBKeINO5lMLFSKBYB0gNui3V1q+LknlQ2oE79SSFEu?=
 =?iso-8859-1?Q?TZCmecqxrdQOueNHU3xRW7MRPF3ZPKlorCItV3wYMKQ65AnaUdahAZbPRl?=
 =?iso-8859-1?Q?OkWDZVRmiE7+lhQNOw0V88IRHjmv0YFlTwpNirmagmXKRQO82ZQ11wXkaa?=
 =?iso-8859-1?Q?MZI6X048H4yE9+QvceOLRfFU6DMMKWheoTx83m1caVoqQkb2Y4Yob158P9?=
 =?iso-8859-1?Q?rzUpyG+IGoLJSA7Y4HL9XdVwidJS9XVPWCLlCfFT/ptR3231Qdu2amZJCe?=
 =?iso-8859-1?Q?DEfjxeztWbthHpz1ZbMjwh5RkhHaGZS/UpImnnj6dwZH32EwSwgk7mLI2W?=
 =?iso-8859-1?Q?V4kjrbjOyJxaqPtWCecbVR6FvfDThZKWaWiLvrISSLZJaxMP3saFX7Qt90?=
 =?iso-8859-1?Q?K39Zo4dc1eIadqgzMb6icRabKgYmQvUMgbJh6BDqgXhBGnYVADAYFfwopA?=
 =?iso-8859-1?Q?oT30+LDMWFGPkYRj0ymiVmbyWx56FddXZErPXmTVQy/DxKATaYXuU1Mh+O?=
 =?iso-8859-1?Q?oy0SB6YlS0WLZ5NIgT00mW/rLNofrFi3OrWF9JPPsDSOOHv72Y1ns55yO8?=
 =?iso-8859-1?Q?Iek0fKjg8FUXoFGJckd8mmWokOgy1//8aBXNAVgLaoOcAq0hWtuWwGbUz+?=
 =?iso-8859-1?Q?5fyrlML1KAzcL3yRMznZp6E82J3/8+BoPMNhqp3TiLfmIeQu5h0WMTdDme?=
 =?iso-8859-1?Q?ERGOsXBHn+bUaHzAIZUEqO6fy/i7AvS8GB1NsuDBOCHJZkSBvjRJaIVb4R?=
 =?iso-8859-1?Q?m+QIMsSKG5M5U5FLV1Mi+Zpv9cQ9MPWSgHyKVJNqqzGiKZaVjzrfA5JF5w?=
 =?iso-8859-1?Q?B84joUNCqBrpmTRkNZ5KhOf+4HSZ4S8HX8wb/Y2/+VDW5Er4nJhLVhrvGN?=
 =?iso-8859-1?Q?Vw6aV3Ko2En/MSNkZFzOnNFte0srYaBVKMPNCWe7t8mf8pFAtEgRiwj9LM?=
 =?iso-8859-1?Q?08q2mtQqKfmgVfx37mAZuGMltsjr/jOFMlhh3YT/vbXyqDnGB+oRwmnqAU?=
 =?iso-8859-1?Q?twSek3x6YgZ6Z9jSzMyspeiJ6696oRUknLVrlp1tPQYE8gMr/bhoMXL0DZ?=
 =?iso-8859-1?Q?oSwP4B2q2exX12h0BwWWwrSGX04fnr4BVrnVhb+WUImoqzf76lmQ1nHlaa?=
 =?iso-8859-1?Q?w4yL8vI9bgFnWJougRsxJ78O1IbcSeJtJ9oAXNTrd9OyHLMB/2XARt0QrC?=
 =?iso-8859-1?Q?AgYTDHY2KjEc0+e49aVc9hfK7L9Oc3Sli4vJBsCV+e++Sg+aEda7AoGeAu?=
 =?iso-8859-1?Q?ks4bOU9QC3PRYEqE9SEDyE3+W1phIovGqFuranBlEPk19r2vevd91TV+dE?=
 =?iso-8859-1?Q?hEVH3UdW+Qlrf5ZpdkTci026TM235WoAWMaE9JqWoA94pz8/ZyxrR/rt/S?=
 =?iso-8859-1?Q?BjIvx+sms8U4mVp7CPC8Lv/VkE3nSS51PKj0MqTZzj9OAkKDkHUTGixkdI?=
 =?iso-8859-1?Q?ZW1c/JDtZvTNsFEcXRuQRwTJMGRJs233yHbQ7vAVPigctMDS9MLM1VG8pF?=
 =?iso-8859-1?Q?vgKfBGhyytFe2qixUWddWXSrWjUxiRMeFzNNJL/cWIO4A4RrVrYngz+usM?=
 =?iso-8859-1?Q?APVdxCWOLCjphByQR8RSscnaM1IwXelogqnpQFXrkvY0IDzRtt/NRu6Czh?=
 =?iso-8859-1?Q?e+GWfZReyg=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH8PR12MB918461.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0977e9c2-cf5b-4099-59a0-08df5fe24712
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 04:15:56.9067 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 7VK4+8s1ve7ms4PAJ7mAHgpdCOTLIS5nl/kjP0Gw9Airn0PyO8Fi1HtEcPPDif7ITkZUaJn0RnNMsS/+MbCvcQ==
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
A follow-up patch would be good. kfd_process_device_data_by_id() is called =
one too many times. This code could be improved by checking upper bound for=
 args->n_devices < MAX_GPU_INSTANCE.=0A=
This should allow to have struct kfd_process_device *pdds[MAX_GPU_INSTANCE]=
; in stack and reuse it.=0A=
=0A=
Best Regards,=0A=
Harish=0A=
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
Subject: [PATCH v4 1/5] drm/amdkfd: check every device ID in the map and un=
map ioctls=0A=
=0A=
=0A=
kfd_ioctl_map_memory_to_gpu() and kfd_ioctl_unmap_memory_from_gpu() take=0A=
=0A=
an array of device IDs and an n_success count, so that a call that was=0A=
=0A=
interrupted after some of the devices can be restarted. The map/unmap=0A=
=0A=
loop starts at n_success and is the only place that checks the IDs, but=0A=
=0A=
the TLB flush loop after it walks the whole array and expects every ID=0A=
=0A=
to resolve. With n_success =3D=3D n_devices the first loop does nothing, an=
=0A=
=0A=
unknown ID in the array reaches WARN_ON_ONCE(!peer_pdd) in the flush=0A=
=0A=
loop, and the ioctl returns 0. Any process that can open /dev/kfd and a=0A=
=0A=
render node can do this, and with panic_on_warn=3D1 it takes the machine=0A=
=0A=
down. A reproducer that calls MAP with a valid buffer handle,=0A=
=0A=
n_devices =3D n_success =3D 2 and an unknown device ID gives, on a=0A=
=0A=
downstream kernel:=0A=
=0A=
=0A=
=0A=
=A0 WARNING: drivers/gpu/drm/amd/amdgpu/../amdkfd/kfd_chardev.c:1420=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 at kfd_ioctl_map_memory_to_gpu+0x347/0x350 [=
amdgpu]=0A=
=0A=
=A0 RIP: 0010:kfd_ioctl_map_memory_to_gpu+0x347/0x350 [amdgpu]=0A=
=0A=
=A0 Call Trace:=0A=
=0A=
=A0=A0 kfd_ioctl+0x473/0x4c0 [amdgpu]=0A=
=0A=
=A0=A0 __x64_sys_ioctl+0x91/0xe0=0A=
=0A=
=A0=A0 do_syscall_64+0xf9/0x540=0A=
=0A=
=A0=A0 entry_SYSCALL_64_after_hwframe+0x77/0x7f=0A=
=0A=
=0A=
=0A=
UNMAP hits the same WARN in kfd_ioctl_unmap_memory_from_gpu().=0A=
=0A=
=0A=
=0A=
Look up every ID in a first pass, before the map/unmap loop changes=0A=
=0A=
anything, and fail the call with -EINVAL if one does not resolve.=0A=
=0A=
=0A=
=0A=
Before, an unknown ID at or after n_success failed the call after the=0A=
=0A=
devices before it had been mapped or unmapped, without the sync and TLB=0A=
=0A=
flush for them, and an unknown ID below n_success went unnoticed: for=0A=
=0A=
example [unknown, gpu0] with n_success =3D 1 mapped gpu0, warned and=0A=
=0A=
returned 0. Now no device is mapped or unmapped and n_success is left as=0A=
=0A=
passed in.=0A=
=0A=
=0A=
=0A=
Fixes: 5ec7e02854b3 ("drm/amdkfd: Add ioctls for GPUVM memory management")=
=0A=
=0A=
Fixes: 626803d1f217 ("Revert "Revert "drm/amdkfd: Add memory sync before TL=
B flush on unmap""")=0A=
=0A=
Co-developed-by: Sai Ankith Averineni <SaiAnkith.Averineni@amd.com>=0A=
=0A=
Signed-off-by: Sai Ankith Averineni <SaiAnkith.Averineni@amd.com>=0A=
=0A=
Signed-off-by: Praneeth Vallem <praneeth.vallem@amd.com>=0A=
=0A=
---=0A=
=0A=
=A0drivers/gpu/drm/amd/amdkfd/kfd_chardev.c | 31 ++++++++++++++++++++++++=
=0A=
=0A=
=A01 file changed, 31 insertions(+)=0A=
=0A=
=0A=
=0A=
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c b/drivers/gpu/drm/amd=
/amdkfd/kfd_chardev.c=0A=
=0A=
index 2d4d05b601dd..34126b50eca4 100644=0A=
=0A=
--- a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c=0A=
=0A=
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c=0A=
=0A=
@@ -1332,6 +1332,29 @@ static int kfd_ioctl_free_memory_of_gpu(struct file =
*filep,=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0 return ret;=0A=
=0A=
=A0}=0A=
=0A=
=A0=0A=
=0A=
+/*=0A=
=0A=
+ * Check every device ID in the array before the map/unmap loop changes an=
y=0A=
=0A=
+ * device: a call that fails part-way would skip the sync and TLB flush fo=
r=0A=
=0A=
+ * the devices already done, and the flush loop walks the whole array.=0A=
=0A=
+ */=0A=
=0A=
+static int kfd_check_devices(struct kfd_process *p, const u32 *devices_arr=
,=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0 u32 n_devices)=0A=
=0A=
+{=0A=
=0A=
+=A0=A0=A0=A0=A0=A0 struct kfd_process_device *pdd;=0A=
=0A=
+=A0=A0=A0=A0=A0=A0 u32 i;=0A=
=0A=
+=0A=
=0A=
+=A0=A0=A0=A0=A0=A0 for (i =3D 0; i < n_devices; i++) {=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 pdd =3D kfd_process_device_data=
_by_id(p, devices_arr[i]);=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 if (!pdd) {=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 pr_debu=
g("Getting device by id failed for 0x%x\n",=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0 devices_arr[i]);=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 return =
-EINVAL;=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 }=0A=
=0A=
+=A0=A0=A0=A0=A0=A0 }=0A=
=0A=
+=0A=
=0A=
+=A0=A0=A0=A0=A0=A0 return 0;=0A=
=0A=
+}=0A=
=0A=
+=0A=
=0A=
=A0static int kfd_ioctl_map_memory_to_gpu(struct file *filep,=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 struct kfd_process *p, void *=
data)=0A=
=0A=
=A0{=0A=
=0A=
@@ -1379,6 +1402,10 @@ static int kfd_ioctl_map_memory_to_gpu(struct file *=
filep,=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 goto get_mem_obj_from_hand=
le_failed;=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0 }=0A=
=0A=
=A0=0A=
=0A=
+=A0=A0=A0=A0=A0=A0 err =3D kfd_check_devices(p, devices_arr, args->n_devic=
es);=0A=
=0A=
+=A0=A0=A0=A0=A0=A0 if (err)=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 goto get_mem_obj_from_handle_fa=
iled;=0A=
=0A=
+=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0 for (i =3D args->n_success; i < args->n_devices; i=
++) {=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 peer_pdd =3D kfd_process_d=
evice_data_by_id(p, devices_arr[i]);=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 if (!peer_pdd) {=0A=
=0A=
@@ -1481,6 +1508,10 @@ static int kfd_ioctl_unmap_memory_from_gpu(struct fi=
le *filep,=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 goto get_mem_obj_from_hand=
le_failed;=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0 }=0A=
=0A=
=A0=0A=
=0A=
+=A0=A0=A0=A0=A0=A0 err =3D kfd_check_devices(p, devices_arr, args->n_devic=
es);=0A=
=0A=
+=A0=A0=A0=A0=A0=A0 if (err)=0A=
=0A=
+=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 goto get_mem_obj_from_handle_fa=
iled;=0A=
=0A=
+=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0 for (i =3D args->n_success; i < args->n_devices; i=
++) {=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 peer_pdd =3D kfd_process_d=
evice_data_by_id(p, devices_arr[i]);=0A=
=0A=
=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 if (!peer_pdd) {=0A=
=0A=
--=0A=
=0A=
2.43.0=0A=
=0A=
=0A=
=0A=
