Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2AE2606A31D
	for <amd-gfx@archiver.kernel.org>; Sun, 13 Dec 2026 17:40:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=YF+GA7C5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 780EA10F21A;
	Sun, 13 Dec 2026 17:40:28 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011017.outbound.protection.outlook.com
 [40.93.194.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 00CC110F235
 for <amd-gfx@lists.freedesktop.org>; Sun, 13 Dec 2026 17:40:22 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FSeCOWqtx5ITX/If8Pfm7yyjfAWVeODmEqjO9nHkMl5d3iUub6prFcP5DrcrrpTdc7Ylv9R6xIHfqzRJeyiQUo93gju4YRihls4ODhYLhTkHmFTknAI3C8H1qbBQ9410ZWsBxvcy6jmNeY1zLSOcwgcFhj+TfLDGXLfTtVvDXqIn+aNQwktO9HOEKYVlNpwMA8ILfaV2HOAfR+kqYr4+aR77ycWQQD9erOX/n+7sstYrhB/JlY7qmOFl+x6XuTspZWZwaV1B6KGS7me3WHGGy7u7By5HCc9TJFGeE0lIy+DtIKucG1iTqd/q8zsBSYMn8gexDDEO2Jl8FJ4gyl4ToA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8PlM7qbs0jn4ZYe00MPOLn02b9W/Sn5V8aW6mCuWF/Y=;
 b=UHQe1meCi1pMa92KnPzRzkedxHPATnP0lJhZUAvVtoPBs+TVspUDXuZWgBeddYL2lfxFrjeuJD77A7+/1pgPbJbkiIodC4iObaresTg538Y1auCAurDZ/+B3pLnyyjjyMxRZ8Mp6xEvcKrP4tm0yl73YPhmgEjaIMDGqDzwOvfPaPtd96mzAOhzZCeEloGwD6kVCE5ORtyWaVkiJqf5u2eJU04B2yi7M7BgRMEWm0CsC0L4D+HThgpigW6FpI4Y8NoJtH5b+wpqNk5ctGeveV/dyL0A4SNET+XbFTpFPGQVfGacn3lZ7kjXyJ2BmFLH6alTZmKa75jrQj4WVTbs3LA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8PlM7qbs0jn4ZYe00MPOLn02b9W/Sn5V8aW6mCuWF/Y=;
 b=YF+GA7C5+QQjXWiPf2Yo3zkysfUxSY0687Gz7FFVRHOEcUF6tjjza7g3sIyFiAWuHh+CwfDxEXQVakn0us8rV95gsgKpP8GtrXOQLCsndyxCiZ2IKctFvc1y0+cDXfuXR+HRlFlw7c8ySsWN/O+2lXVrx2UjJ/0VuUOexsYCoGc=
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
Subject: [PATCH v4 4/5] drm/amdkfd: reject the render fd of another GPU in
 ACQUIRE_VM
Thread-Topic: [PATCH v4 4/5] drm/amdkfd: reject the render fd of another GPU
 in ACQUIRE_VM
Thread-Index: AQHdiyj+EGesMxLQckGImiTGZr78eQ==
Date: Sun, 13 Dec 2026 17:40:08 +0000
Message-ID: <cfebeee20085ce52895452ecc1b3fc1f95ccf219.1797143530.git.praneeth.vallem@amd.com>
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
x-ms-office365-filtering-correlation-id: 373b2637-b6f2-4f47-2099-08df5940218f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|11063799006|261022105027099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|38070700021|18002099003|22082099003|56012099006|261009223027099003|261028144727099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info: TGEIxK7ocHCwTy/DFisqTGEMMtinZSC3VFHmT0+VJlz65o6U2nB2o4BWUriGOzmDjfaOkveqIIuq6xXRe+YW2wyqCFdzqwL99B4lCzgyD999yXITCncdZevWBAORtUdilzMtYwUVToUqaS1fB4tFGNV6Xv0UHmj68Hxp+R0JfyT6WNhWnPaOuBd8mbVG1M8wLLTmWs0ZZ8fbw+M91DUaERywMg8hcrbLxXo52VnRMKe25hf9A70tiB25ASLO6eRng7X1lYM/2nTM6lFX7ooK3u4sV20vnuM5doOlZbOvZZ8IpD8j/70dMIfWXPH2mEap5b09t/6btjDUB9twVnpDjXXe8urt81hM/SHkKnVXMP+/DZNPOxMGcclA2V5CC+h8epd3gobd2HqCQfDQ/zl7re+8EEZs2XOp+l2SMstNgAOyC6LiW9i3JFuPMfWMOiitYaDnNI5EluTw7EpD6sUrZE/aaldnYW/ptemA0yk8JyzrWtm6jeAAh+fSTyS3Oij+keAlC454D2SjgUWNT35vexEsxotdhQCXSV57gYYSKuGAk1E63mdyD6CSdpv4puS+NvsZPwuRMQUL7RKC9xS42Iq1R+eI0+iMmIX3jt1JVUqIa+y77rWdfUCZm+kGVMnuWdV8zOiIOCxBkt8Xkdb2l+oe0G55CB3q1gxolC55ONQcnZF/r9Le1l7qbby7nLVMtis9pAUuSodzwPNBYmDXWMycvIqSqCOlJ4Gu1+GbtrU=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR12MB903269.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(261022105027099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(38070700021)(18002099003)(22082099003)(56012099006)(261009223027099003)(261028144727099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?CLJjXHlfF3zeGpwV9MGXnpuf0EMbOBz3qJsQBHjKE4TX1katVWZsZH6fQP?=
 =?iso-8859-1?Q?2JAH6R+N+loi9qaFARVnv2t4pY5Uh1rA0Ust5TM+HlYYb8NnPHnGp8i/rf?=
 =?iso-8859-1?Q?RC9H/LxZs+LsRpXWtEPPiPKxCDwzN76aC87FaQ8YQVkMz+zdJobPIF+Rb7?=
 =?iso-8859-1?Q?DKDi9ClinWVp675p8E0xV8S5JIyToXpmyZA99HStyj9u0o895nPOvyvfIP?=
 =?iso-8859-1?Q?YU7L2E2Y0AL0/SLTvADb2dQ/8ZmgoywNXpnCV2Q0pYr9btKZPRTzPQXq40?=
 =?iso-8859-1?Q?rSY0tnjgvQ7yJCZIoZ05wFz/loaBfEw/xAjmKzKvVJ0dP0b7sEjmWzg6WV?=
 =?iso-8859-1?Q?A4hhCt3VgjH+CWWCeaw3jcXH/nhjWZJiiaKjEwXf1BVwssMMUdDUcOnidM?=
 =?iso-8859-1?Q?4/i82xa+nIvWixZiPr1sZBbkU3BUFDLkqIZrPpmIWfAZymFy239nCCB3YP?=
 =?iso-8859-1?Q?zoh1PDZG+Qoi3E1Q08Ymm08gfjSpQh0w1lE1+83apc01amreezCEZMap4F?=
 =?iso-8859-1?Q?WU1eDZv+y9QMcKy2djWjVlYU9gWRGErOJti/vzQheeEFFQqHSb7PLsz82I?=
 =?iso-8859-1?Q?ymATse7dh5gz65TaWncJRWFu5/IvZ1ZbW1CN1EYg5Xc7rieHqdNzZo2K8c?=
 =?iso-8859-1?Q?ZkOckimzy69IqP0Aw4nFnVl+z7sPDPxG5RFQYvnVANI8uxloOcTEoPckM1?=
 =?iso-8859-1?Q?C3fk30e2Y5s9zGHVkDgrZXWI0dF2IB8ct5PYQAPeHUcauHHJqMhvTsv3JF?=
 =?iso-8859-1?Q?IGtka/FRDuEl6ZJLl1EoqB/ZSj2pa/A4JmPYyF+Wv5d64HsoTTSjm24vVt?=
 =?iso-8859-1?Q?zK5BhfvVMFfcRiOtVayPMV/0MO1HVtjUhA2n0vngCXIt7YtTEONqZjq9M5?=
 =?iso-8859-1?Q?V+9K2jsEteVtsr3AauDZ6B/LwJGe2gHOBq+PsI4y5mqbeiAMdY/BSfbJRV?=
 =?iso-8859-1?Q?n3UBOwUPusGKMcQN8++OKtqULZtokVL4KSJFK/W1mScEgtXeLTjYobZ5sQ?=
 =?iso-8859-1?Q?T6jcPXNLv7Ch1lmCwAeTHlM4etv19+ujrpZx3WRzhNbkR50UdfebSqzZhX?=
 =?iso-8859-1?Q?Xhm6Duf70V9BUxznP432YzdPvIDxROqQ6krX6d9lJDpcsxew1GYFuZEDQB?=
 =?iso-8859-1?Q?+xP7gYkXGRtwlqvedz7aWJtLAqlP4q6nFRjEPE9VzpNDnbrx1Bq+qMTcmH?=
 =?iso-8859-1?Q?NWn5dZboCYo3/vT45dUKCsxtdLTMaEVazAOR2k5mECZcqAR6qXIn79FJyG?=
 =?iso-8859-1?Q?+qKCVTAhO2DIu/YoPQyV5ZeFG+4yYaiMLzduV0HaJUZ19kgGiM4yOU1d0r?=
 =?iso-8859-1?Q?s9jA12fvjH4wvN9b6xiGQdjugtj8/9W8tMjBHMuP2r1KOOaDcSFGkt4XjQ?=
 =?iso-8859-1?Q?U/b9gmfkubepD/LcDyCgzOFpJNliqZfv4PtYbfWjrm+WuH/mLHvch9q7aA?=
 =?iso-8859-1?Q?WfI0N1HxMkon/3UN6IStZCViRLNxxPj6p5G3/P74b0I+wILazam8XD0ltJ?=
 =?iso-8859-1?Q?jm42twkX9/lkLWSL5WfcW4/ZBKI21fypK+n+Qbbt5nbhBkZs7GpsHa7fJC?=
 =?iso-8859-1?Q?iDHbqkAzoAJFrn50g+AD6lprgiwEJadFPV0TGow7ReSbB4x0sIOyoKYDf7?=
 =?iso-8859-1?Q?pu/FPfBReW0t2APcWg5KmVGo3KmGv44agH82QKjom5O/2pM9Iu9zuiCFE3?=
 =?iso-8859-1?Q?NZ4rQsGf+3AkO/iyfIN6NN3HVjpl3L7yUqrHxNhyFAIefHBOV0E3y76fgg?=
 =?iso-8859-1?Q?Clr90BSfVhpvDXHZqotZ7+pp4QKeGb6hAB7eCaDRR/5gXl?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LV2PR12MB903269.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 373b2637-b6f2-4f47-2099-08df5940218f
X-MS-Exchange-CrossTenant-originalarrivaltime: 13 Dec 2026 17:40:08.3467 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 1XJDO6omrwGEq0oNa3SPfplq5+KrKmlSFt5At1KEfEDYsT2fkliWRgowA4cwIxWE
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

kfd_process_device_init_vm() only checks that the file passed to=0A=
AMDKFD_IOC_ACQUIRE_VM is an amdgpu DRM file, not that it belongs to the=0A=
GPU of the process device. Any process with access to /dev/kfd and two=0A=
GPUs can pass the render fd of GPU A with the gpu_id of GPU B: the call=0A=
returns 0, amdgpu_vm_make_compute() runs with B's adev on A's VM, A's VM=0A=
becomes a compute VM and B's process device keeps A's file and VM.=0A=
Later KFD allocations and mappings on B then go to the VM of A. CRIU=0A=
restore passes its render fds through the same function.=0A=
=0A=
Return -EINVAL unless the file belongs to the DRM device of the process=0A=
device. Partition render nodes point at the DRM device of the whole=0A=
GPU, so the render fd of any partition of the same GPU is still=0A=
accepted, as before. Also drop the stale kernel-doc about a NULL file,=0A=
which amdgpu_file_to_fpriv() has rejected for a long time.=0A=
=0A=
Fixes: 5ec7e02854b3 ("drm/amdkfd: Add ioctls for GPUVM memory management")=
=0A=
Co-developed-by: Sai Ankith Averineni <SaiAnkith.Averineni@amd.com>=0A=
Signed-off-by: Sai Ankith Averineni <SaiAnkith.Averineni@amd.com>=0A=
Signed-off-by: Praneeth Vallem <praneeth.vallem@amd.com>=0A=
---=0A=
 drivers/gpu/drm/amd/amdkfd/kfd_process.c | 22 +++++++++++++++-------=0A=
 1 file changed, 15 insertions(+), 7 deletions(-)=0A=
=0A=
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd=
/amdkfd/kfd_process.c=0A=
index a5ec822077b6..0e62593f3f47 100644=0A=
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c=0A=
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c=0A=
@@ -1939,13 +1939,12 @@ struct kfd_process_device *kfd_create_process_devic=
e_data(struct kfd_node *dev,=0A=
  * kfd_process_device_init_vm - Initialize a VM for a process-device=0A=
  *=0A=
  * @pdd: The process-device=0A=
- * @drm_file: Optional pointer to a DRM file descriptor=0A=
+ * @drm_file: Pointer to a DRM file descriptor=0A=
  *=0A=
- * If @drm_file is specified, it will be used to acquire the VM from=0A=
- * that file descriptor. If successful, the @pdd takes ownership of=0A=
- * the file descriptor.=0A=
- *=0A=
- * If @drm_file is NULL, a new VM is created.=0A=
+ * @drm_file is used to acquire the VM from that file descriptor. It must=
=0A=
+ * be a DRM file of the GPU of @pdd (of any of its partitions), otherwise=
=0A=
+ * -EINVAL is returned. If successful, the @pdd takes ownership of the=0A=
+ * file descriptor.=0A=
  *=0A=
  * Returns 0 on success, -errno on failure.=0A=
  */=0A=
@@ -1953,6 +1952,7 @@ int kfd_process_device_init_vm(struct kfd_process_dev=
ice *pdd,=0A=
 			       struct file *drm_file)=0A=
 {=0A=
 	struct amdgpu_fpriv *drv_priv;=0A=
+	struct drm_file *file_priv;=0A=
 	struct amdgpu_vm *avm;=0A=
 	struct kfd_process *p;=0A=
 	struct dma_fence *ef;=0A=
@@ -1970,6 +1970,14 @@ int kfd_process_device_init_vm(struct kfd_process_de=
vice *pdd,=0A=
 	p =3D pdd->process;=0A=
 	dev =3D pdd->dev;=0A=
 =0A=
+	/*=0A=
+	 * Reject a DRM file of another GPU. Partition render nodes point at=0A=
+	 * the DRM device of the whole GPU, so any partition of it is accepted.=
=0A=
+	 */=0A=
+	file_priv =3D drm_file->private_data;=0A=
+	if (file_priv->minor->dev !=3D adev_to_drm(dev->adev))=0A=
+		return -EINVAL;=0A=
+=0A=
 	ret =3D amdgpu_amdkfd_gpuvm_acquire_process_vm(dev->adev, avm,=0A=
 						     &p->kgd_process_info,=0A=
 						     p->ef ? NULL : &ef);=0A=
@@ -1981,7 +1989,7 @@ int kfd_process_device_init_vm(struct kfd_process_dev=
ice *pdd,=0A=
 	if (!p->ef)=0A=
 		RCU_INIT_POINTER(p->ef, ef);=0A=
 =0A=
-	pdd->drm_priv =3D drm_file->private_data;=0A=
+	pdd->drm_priv =3D file_priv;=0A=
 =0A=
 	ret =3D kfd_process_device_reserve_ib_mem(pdd);=0A=
 	if (ret)=0A=
-- =0A=
2.43.0=0A=
=0A=
