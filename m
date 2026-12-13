Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4139A606A31D
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 17:40:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=vGxMpF8x
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C0AEC10F235;
	Sun, 13 Dec 2026 17:40:28 +0000 (UTC)
Received: from CY7PR03CU001.outbound.protection.outlook.com
 (mail-westcentralusazon11010068.outbound.protection.outlook.com
 [40.93.198.68])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6665D10F21A
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 17:40:22 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NTyXtXWXi1PK+sl/SRB9DcG7kC4gCehJ/SHlxaks26VT15ojdQO455E5ZNJniEoawUDjX2HzEhz2NODE1plsCnf1lt/LaeCkrhWwfRHGsBGGeNGrVCHq+BGFKrRXE17VwohaF2HWvwmX2WdVdbmzm+yoqWMLroRw9WU1gs3+nQFUe8lopzyU6NoAW67tYXM5OmZdw5nygXS5aSldfRjIS1eu3hQa/QYmQ/XN8tkbuUOt7NBuZzR6uam5hYXS1nQlaARK9IlkAxEdUT0Y7t+HFTpyFyr0zdGdIBxfGwf+VBcEAW2Om2HPuGxPdI0BQKFSmwOHFZZL1uwiVqLRSrrUcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kUIJczKMgb5ddq8LDLoCIO6lpHlRsbpKW7Z4mDnqOk0=;
 b=AaPx4wYc5XGEa/EYgxYN7SJh4iu52HB4Ajv8N/9cp2FELt0NqXp839sqJqNBNdW1NpTg+NLl6LQHmuRAdYHOKCqjVFMD+3jFM14wC/I0zeRpfkDci5EruLFZ4L/QPEOpr4GcLRhRR4nsL3Mv+4o6YnNa6i0JxEdu8ah2aGqIvv+H2+Jti3ETWJhWC0NTm5ZAU41AVaKMzM2HJTElQywwHaauFN9LISH2ccHcE6THneaYknrCmsvL+L3pxs5GFFCAJkphNbSWxPxl8YxCfCxq2y8VxktJQ55Cj/fsLabr6P9dsHT9lIhA05cqd2D7hAPOJcHRr99Y8Wk3dD7Y0ZEtzw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kUIJczKMgb5ddq8LDLoCIO6lpHlRsbpKW7Z4mDnqOk0=;
 b=vGxMpF8xeL3KA7hh1dn1V/Ebb+0fNbZWdBA2QE36MIy2XU69rFNzkWUFwvnnQUr2FntXBNUoy46fwmtAFJO0qZPudca45Mcf9fWpk/5kdfNUnPw555QIvFeNTBQ840WE27AuM+2dwN4RkgVjX/8uaNPj6lSUKaoe5qyRXfKUo7Y=
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 (2603:10b6:408:40f::22) by SA3PR12MB7950.namprd12.prod.outlook.com
 (2603:10b6:806:31c::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 13 Dec
 2026 17:40:07 +0000
Received: from LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1]) by LV2PR12MB903269.namprd12.prod.outlook.com
 ([fe80::29c8:652e:e2b0:4dd1%4]) with mapi id 15.21.0688.013; Sun, 13 Dec 2026
 17:40:07 +0000
From: "Vallem, Praneeth" <Praneeth.Vallem@amd.com>
To: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>
CC: "Kuehling, Felix" <Felix.Kuehling@amd.com>, "Deucher, Alexander"
 <Alexander.Deucher@amd.com>, "Koenig, Christian" <Christian.Koenig@amd.com>,
 "Yang, Philip" <Philip.Yang@amd.com>, "Averineni, Sai Ankith"
 <SaiAnkith.Averineni@amd.com>
Subject: [PATCH v4 1/5] drm/amdkfd: check every device ID in the map and unmap
 ioctls
Thread-Topic: [PATCH v4 1/5] drm/amdkfd: check every device ID in the map and
 unmap ioctls
Thread-Index: AQHdiyj+WXHjxWEY7kCP2cYDG50gtQ==
Date: Sun, 13 Dec 2026 17:40:07 +0000
Message-ID: <3e91744e1f50683bd8ad0ea152ee33d4d24a1921.1797143530.git.praneeth.vallem@amd.com>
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
x-ms-office365-filtering-correlation-id: 7fac0d2e-b847-4a34-14c0-08df59402118
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|5023799004|11063799006|261022105027099003|261022075727099003|261021135927099003|261021121427099003|261026121527099003|261026140227099003|38070700021|18002099003|22082099003|56012099006|261009223027099003|261028144727099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info: xATBF/1/wM3md/PmH9ZVYGVaIx3LS22hYqLtiDlB5B55Jag3pvRNwfZkn6rnL1N+MFqmTZdFgc2n0Kmcc6c0Q4IJsZNfz8LiHdS+fdhXrKQhfewebOXnLQK0T3kje7MvOMQHT+nPO/Ks0mvUNxPXrm9uwvtjyun9zbNF9DVDRjLxU5ipLrN/SotM8rNTiZ9Y0BrSvkW/fyyZshqW/TKg7FnnO/ONNt+WpfRDX9AtDbNsNhLLXVvoH0vzRutUP2wHenwKajUmtbWDD6oTEuW7ilEtvWKcOuxQm3pzm4djD9a0Epd6rzlDFdcAqkwx9Wuj/o4GZiEi3BlhI4Gp0Sn1R1oPIjN3KVEuhl+SBNUl5/aZfHCjnKhGrHxXOVnhsN35gwEjRHg7ZuoGrJVu76Zb+J9zSnRRAy8fnbjmeD8/dSNH79jCECZCxhMuBZDyGjM1S0GPrn5XEkquDTDNXK/oEQE8rkhHhfj6wp31h41i/NpE7w5VEaXYljwZEK77ZKyymn7LwzhSVJprIXLrAS0fmIEWDWUoSxEMZ1BxzJhR2w8Q4i8+8+lf1x6A19F621YEr8+MbJVsVqitEg/nOPtNFNmlXXjlH0TSaTfX9B0AXqFDBX7MUX9IwGC7X84F+p7N+m6S0YjheRsxkXmWkpG+uzeaixImWnWNrXLnqmqAixhWePhLdhIwCA24qnYs6h+awbsWCts8ghw49ezekc6nI7Yid7HhWbSGQpk2hwxpvJo=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR12MB903269.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(5023799004)(11063799006)(261022105027099003)(261022075727099003)(261021135927099003)(261021121427099003)(261026121527099003)(261026140227099003)(38070700021)(18002099003)(22082099003)(56012099006)(261009223027099003)(261028144727099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?w1ZuES0h3rjS2EI0pUKfYsrBWBSdkDyAr51LFv//oSBAL+2bGmnJcExWge?=
 =?iso-8859-1?Q?S+KwZla9brsWsTW7hs20U2M83V3WH7a1misbzgbM31PC2MjsH9anQkeFw6?=
 =?iso-8859-1?Q?+OIg9vOGbUzs1ZlP+c6AdjnFHnqyoS0oLR7Ceu1BrhdUhQ8//kSSz6MfB6?=
 =?iso-8859-1?Q?yeuEweQY1ZeJvU32aF8jk67LxZclvez8cjd/en6cyEmve3E1VfkEyPn8dd?=
 =?iso-8859-1?Q?mZ7l3QdN6xRgeB6jW2c4nS8IUlXMJuft0FKSgItdA7avgs3VTtaf5cx6jx?=
 =?iso-8859-1?Q?uMUO1Y43e5Vofxo42bgFTcLRhCekOaZMU6/JpomMa60BhTDFPHfixc0s68?=
 =?iso-8859-1?Q?9Q9cJCnrA7isezEdtj+5rzEtESGjrcCtWcac4gjqZE266ET6iUdN8tFf21?=
 =?iso-8859-1?Q?sHkd7/aXxSWb9yOtg6Zt51Ty3ZcSet6Sg2RoQWA1azx3Q+rPmFci9y6bYp?=
 =?iso-8859-1?Q?qkxN6huW4DtrM91oexTtNOi0cZKoiEhI8/Wp2o0S0LPzZMrJ2O0YjFvvWi?=
 =?iso-8859-1?Q?OG3fHDcZ2h7FXJJH/cpzleNxYKyQrGxnKd1s15ANetPxLyXbTskCgMma1o?=
 =?iso-8859-1?Q?2hyokP1ZUkWkeq07HcquBR18rZGNmCC+89mBgYX6APRVLdXXZAQNpsD38U?=
 =?iso-8859-1?Q?lfWWjL0BMUaE6QEaqUMU994A4uBMreSpXY5N/CkqPqYqMAqFYVY4VcALGB?=
 =?iso-8859-1?Q?2oLgSs2odw5058WyPWGAqyRTDMCvNb6GH6MD+K99WcyCHfvRRfD0g2vyaL?=
 =?iso-8859-1?Q?Pa3utezthca7xV8hlzp9StGmRWQDpnpp2Rxq0rbRQCK2do6Z0LgYOyau6C?=
 =?iso-8859-1?Q?xJck/dRD9n7n1eDBu5kUjDewV/IeQbVYQFzdU8IucWS3aNPBjhYSVt565v?=
 =?iso-8859-1?Q?zcU8UaI2q6IRWxjLdwa2XIqQgJlxY1VGHzZRN2kDl79uwdjSzJ9lPigMcY?=
 =?iso-8859-1?Q?c/Wa9/EoG/ca0MaG9Zz6SXH3yRQAES+ZxpEUbeYG7FLTMiMtBt6L6XNOz3?=
 =?iso-8859-1?Q?ePROCTgIlMnWXrAeAiCKvdD3y0RVCykEK4/VUK+hmKCyBNPN8I/F8Mm/v2?=
 =?iso-8859-1?Q?91e1/a5w0Pc4RK3zOKug3u0ixODEwX9U1dlgwcZItdGj7J1p/uHmvAC/fT?=
 =?iso-8859-1?Q?V8zAqGzJUNHdZ81R3yon/Ml1DdbyH6QAnSRc+6cu1LUz9xQJJ37BKMSMwk?=
 =?iso-8859-1?Q?7loOB/R+aP7eBF/aICEu5Wp+wTApw2zjbO8LloxddozBFU2AYANCx4sUul?=
 =?iso-8859-1?Q?fcCa7jADZqcUOV+E1iq8xryzgtdujHVxl0MBV8rFK9ImGI6wrvydX7/gma?=
 =?iso-8859-1?Q?xi2IXr8ZjQ4IUQ3pEDLHs/uY5rd+HgRoJytW0/iehVOCHmlhO4zXJkj90D?=
 =?iso-8859-1?Q?vx77Bl4vAwQes1xxUQEToUSgAB+Q3gIwZUEeWGjve6wV4VX/WxctPkaHUe?=
 =?iso-8859-1?Q?ZmE9kIJs6aBdt+YK7vRFAr0SCKk05z7yEGFSimE1+IrVKDAryLMuOYMXyC?=
 =?iso-8859-1?Q?p1dspQvXlPd4RX1GxKs3dJpv428P519mONdIEyqeNqCJSU2Puo3ZIrLBqK?=
 =?iso-8859-1?Q?NBcOiSxwLthwjd9Jc5xICUP7b5g5qO+0TGDmI1OWzYXureHS8jrc+kgI9T?=
 =?iso-8859-1?Q?NNCUO6lUTrooam7q1bRbnGkkvL4DwEFJePWfBALUXM49EO9PlCOodoTIgh?=
 =?iso-8859-1?Q?teJZKbPQ3h7N2Ric5UiCz3P1SEcW2MV97mDvn5MP4qLpV1v46AUOfmocEN?=
 =?iso-8859-1?Q?7ZVzBZR0ItbWMSW58yp4H1xAT3L7IZIVGF7Lx+iMjlNZQs?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7fac0d2e-b847-4a34-14c0-08df59402118
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Dec 2026 17:40:07.4647 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 084eRfojJJFFXFiqzK66Jerqq5fveGpZuRRw/0O6AswHNs0cbbKLH4q2muOJ8MAw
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

kfd_ioctl_map_memory_to_gpu() and kfd_ioctl_unmap_memory_from_gpu() take=0A=
an array of device IDs and an n_success count, so that a call that was=0A=
interrupted after some of the devices can be restarted. The map/unmap=0A=
loop starts at n_success and is the only place that checks the IDs, but=0A=
the TLB flush loop after it walks the whole array and expects every ID=0A=
to resolve. With n_success =3D=3D n_devices the first loop does nothing, an=
=0A=
unknown ID in the array reaches WARN_ON_ONCE(!peer_pdd) in the flush=0A=
loop, and the ioctl returns 0. Any process that can open /dev/kfd and a=0A=
render node can do this, and with panic_on_warn=3D1 it takes the machine=0A=
down. A reproducer that calls MAP with a valid buffer handle,=0A=
n_devices =3D n_success =3D 2 and an unknown device ID gives, on a=0A=
downstream kernel:=0A=
=0A=
  WARNING: drivers/gpu/drm/amd/amdgpu/../amdkfd/kfd_chardev.c:1420=0A=
           at kfd_ioctl_map_memory_to_gpu+0x347/0x350 [amdgpu]=0A=
  RIP: 0010:kfd_ioctl_map_memory_to_gpu+0x347/0x350 [amdgpu]=0A=
  Call Trace:=0A=
   kfd_ioctl+0x473/0x4c0 [amdgpu]=0A=
   __x64_sys_ioctl+0x91/0xe0=0A=
   do_syscall_64+0xf9/0x540=0A=
   entry_SYSCALL_64_after_hwframe+0x77/0x7f=0A=
=0A=
UNMAP hits the same WARN in kfd_ioctl_unmap_memory_from_gpu().=0A=
=0A=
Look up every ID in a first pass, before the map/unmap loop changes=0A=
anything, and fail the call with -EINVAL if one does not resolve.=0A=
=0A=
Before, an unknown ID at or after n_success failed the call after the=0A=
devices before it had been mapped or unmapped, without the sync and TLB=0A=
flush for them, and an unknown ID below n_success went unnoticed: for=0A=
example [unknown, gpu0] with n_success =3D 1 mapped gpu0, warned and=0A=
returned 0. Now no device is mapped or unmapped and n_success is left as=0A=
passed in.=0A=
=0A=
Fixes: 5ec7e02854b3 ("drm/amdkfd: Add ioctls for GPUVM memory management")=
=0A=
Fixes: 626803d1f217 ("Revert "Revert "drm/amdkfd: Add memory sync before TL=
B flush on unmap""")=0A=
Co-developed-by: Sai Ankith Averineni <SaiAnkith.Averineni@amd.com>=0A=
Signed-off-by: Sai Ankith Averineni <SaiAnkith.Averineni@amd.com>=0A=
Signed-off-by: Praneeth Vallem <praneeth.vallem@amd.com>=0A=
---=0A=
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c | 31 ++++++++++++++++++++++++=0A=
 1 file changed, 31 insertions(+)=0A=
=0A=
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c b/drivers/gpu/drm/amd=
/amdkfd/kfd_chardev.c=0A=
index 2d4d05b601dd..34126b50eca4 100644=0A=
--- a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c=0A=
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c=0A=
@@ -1332,6 +1332,29 @@ static int kfd_ioctl_free_memory_of_gpu(struct file =
*filep,=0A=
 	return ret;=0A=
 }=0A=
 =0A=
+/*=0A=
+ * Check every device ID in the array before the map/unmap loop changes an=
y=0A=
+ * device: a call that fails part-way would skip the sync and TLB flush fo=
r=0A=
+ * the devices already done, and the flush loop walks the whole array.=0A=
+ */=0A=
+static int kfd_check_devices(struct kfd_process *p, const u32 *devices_arr=
,=0A=
+			     u32 n_devices)=0A=
+{=0A=
+	struct kfd_process_device *pdd;=0A=
+	u32 i;=0A=
+=0A=
+	for (i =3D 0; i < n_devices; i++) {=0A=
+		pdd =3D kfd_process_device_data_by_id(p, devices_arr[i]);=0A=
+		if (!pdd) {=0A=
+			pr_debug("Getting device by id failed for 0x%x\n",=0A=
+				 devices_arr[i]);=0A=
+			return -EINVAL;=0A=
+		}=0A=
+	}=0A=
+=0A=
+	return 0;=0A=
+}=0A=
+=0A=
 static int kfd_ioctl_map_memory_to_gpu(struct file *filep,=0A=
 					struct kfd_process *p, void *data)=0A=
 {=0A=
@@ -1379,6 +1402,10 @@ static int kfd_ioctl_map_memory_to_gpu(struct file *=
filep,=0A=
 		goto get_mem_obj_from_handle_failed;=0A=
 	}=0A=
 =0A=
+	err =3D kfd_check_devices(p, devices_arr, args->n_devices);=0A=
+	if (err)=0A=
+		goto get_mem_obj_from_handle_failed;=0A=
+=0A=
 	for (i =3D args->n_success; i < args->n_devices; i++) {=0A=
 		peer_pdd =3D kfd_process_device_data_by_id(p, devices_arr[i]);=0A=
 		if (!peer_pdd) {=0A=
@@ -1481,6 +1508,10 @@ static int kfd_ioctl_unmap_memory_from_gpu(struct fi=
le *filep,=0A=
 		goto get_mem_obj_from_handle_failed;=0A=
 	}=0A=
 =0A=
+	err =3D kfd_check_devices(p, devices_arr, args->n_devices);=0A=
+	if (err)=0A=
+		goto get_mem_obj_from_handle_failed;=0A=
+=0A=
 	for (i =3D args->n_success; i < args->n_devices; i++) {=0A=
 		peer_pdd =3D kfd_process_device_data_by_id(p, devices_arr[i]);=0A=
 		if (!peer_pdd) {=0A=
-- =0A=
2.43.0=0A=
=0A=
