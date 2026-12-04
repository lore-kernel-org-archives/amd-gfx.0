Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1BEF606A32D
	for <amd-gfx@archiver.kernel.org>; Fri,  4 Dec 2026 02:57:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=XCBmcLnT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 395AE10E109;
	Fri,  4 Dec 2026 02:57:34 +0000 (UTC)
Received: from CH4PR04CU002.outbound.protection.outlook.com
 (mail-northcentralusazon11013005.outbound.protection.outlook.com
 [40.107.201.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5B93310E109
 for <amd-gfx@lists.freedesktop.org>; Fri,  4 Dec 2026 02:57:28 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xvab1Lg0QFGhQy+7MNmLSHQHxb9WC9rKjzEZkaOUov7QUzxzYEumTbf+SiLXEEtPW28H/jx7hgM0c1CG/ie07KK3Wq27v8/08dG6HqcVFDp3X3R/XZD4TTU31WAPHYbQuoSzTDdKDTzPeAYOfZd98oeWaQxna10XbN+HD1QFwn5a/UXoeOL2T89f83yhWUYcvEMWZjjrW3pL9eD5LzvXr9yjk2cu5YLyWY3oPMcjlSr/lE66auZMXDYU3hlQTnWhwoMsvgc7Ku9X08Y48PDc/ckFyOZiJwWfgTk/qTBOM4p0McMZpCiFywBXChlNUr7Wzf1rS0o4liD3cACm0QriqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lmI+6nTZm7wbmOYKuzRPTmqTLI9kPMMx1hplePFrpOQ=;
 b=xuY5vRQY8NyreLINUfSrGfDBtjNpLi2jHk/YDa+53XI0af8MjSgkIgOd4z2+2l7KynnJx5pWEHkLWPbrzAlGl/SF+Ey494gT8v2Kb8XznRj5RNUafHPDd7mcqjflVaTv1L490l/BEo1s9frsA1GtQ3CzIo/9v7ihdfA1qXCaxRHbk0CNMno1q7mWKcgdpJ/Pn+Er0OXN2BWnLp+/yS0GflmKFoUe2Iu0HSlC+/eQPYlQS6dZkM3yASDhMlGuZO1hBAme7lcJu0UnG7ubARihUQdyvIRck0UcY0g++LAM92NMpGNQ+krEVEmL0W47OZZlcc3cFnGEQMjytENjKf1QZw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=lmI+6nTZm7wbmOYKuzRPTmqTLI9kPMMx1hplePFrpOQ=;
 b=XCBmcLnThDPBYnselCm+EDXQCGV+JECj3agD1PoYAgHPCIwx2iEadaGhYT8mzPnz8+WvgNifBLjzZsfDjhCwSNKDbUy3CqWqTuCcBUr57prehQuChageLVac4vatuxhvwX2leFfI28fPoJFSY7VwGcSzBxBEa1XXk4ObI8R13Vs=
Received: from CY5PR12MB6369.namprd12.prod.outlook.com (2603:10b6:930:21::10)
 by CHBPR12MB047581.namprd12.prod.outlook.com (2603:10b6:610:369::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 02:57:25 +0000
Received: from CY5PR12MB6369.namprd12.prod.outlook.com
 ([fe80::e019:4cd0:8259:f6b8]) by CY5PR12MB6369.namprd12.prod.outlook.com
 ([fe80::e019:4cd0:8259:f6b8%6]) with mapi id 15.21.0688.010; Fri, 4 Dec 2026
 02:57:25 +0000
From: "Zhang, Yifan" <Yifan1.Zhang@amd.com>
To: "Yuan, Perry" <Perry.Yuan@amd.com>, "amd-gfx@lists.freedesktop.org"
 <amd-gfx@lists.freedesktop.org>
CC: "Deucher, Alexander" <Alexander.Deucher@amd.com>, "Koenig, Christian"
 <Christian.Koenig@amd.com>
Subject: RE: [PATCH 2/3] drm/amdkfd: Fix leaked PTL disable request on process
 exit
Thread-Topic: [PATCH 2/3] drm/amdkfd: Fix leaked PTL disable request on
 process exit
Thread-Index: AQHdgXJ6s24IuDzOKkS4fteiCRVce7dMM2wA
Date: Fri, 4 Dec 2026 02:57:25 +0000
Message-ID: <CY5PR12MB63694E34879518FA87A8E5B6C14A2@CY5PR12MB6369.namprd12.prod.outlook.com>
References: <20261201090028.86494-1-perry.yuan@amd.com>
 <20261201090028.86494-2-perry.yuan@amd.com>
In-Reply-To: <20261201090028.86494-2-perry.yuan@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Enabled=True;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_SetDate=2026-12-04T02:57:20.0000000Z;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Name=AMD Public
 v26; MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_ContentBits=3;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Method=Privileged
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CY5PR12MB6369:EE_|CHBPR12MB047581:EE_
x-ms-office365-filtering-correlation-id: 1ff4f03e-e534-48d5-686e-08df51b25365
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|4143699003|11063799006|261009223027099003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261022105027099003|261026140227099003|261026121527099003|261028144727099003|38070700021;
x-microsoft-antispam-message-info: L/evWxFj+AmM4VcujtrXh3SQZmmgS6NPGGUzM4fMO2lnYWlOSmmaseF2yLJlkOhBvdvIKDaWjcp2voC2Y1k85pYblYHXqFKvoo7QZdzr1twbMSUzj5MsfCqaRb2iyvl7ki0VhTMDikC7794cldgT0VLe67Y9OvsfhKon7hPGLyQB3ob7RyeTm8YAfdkRR3yMaHdhsXwJvbS3q9GTPUFcJQ0lr8DiiXSo2VvvopaNY/QHlyDnWYmbIUH+JPNnvhxprpecAPrsiiVShSvHn9FqsD4ZkXKJCfUuo8YnJADwi9Gedvpb6RECifykStduYs3qEFSEFBc1eTKu367GNrzyRLuxqQ29xuyqiV54Gc6mpjQ5FdNuUPdeFZ39WUwUr+j580fOWhFgT8lK1NcmLUMrUo0bjIfW9hwTSmde7qqlp0Hm1N4UKeNMrMKEnDVoRMsjeN7Ko3L1yt8t31TujKK8Rx74Rv5nxCkHneYynaNNyxnybTPe6bUYpJwHyB5AjRFD7qZJxyenG5BhBrusGEIIjmOF5a3BwI4oK4e9vx22QbHutpls0E3M39sz9+lWaJ6Niq5DppfW+7UeZ+EJSaprNQj17pOg0IIVxmacHYggfBIsyrofdqfV5M3HcwF1Ig/VLoxLtFUvbBCb/chi4rgaPkDTzi4KOm6+cfknqgVBcQH+udZnFuAyj81mwcwNPw3dsCDeYHytWLUrr0cX9PznRZbPLQljt8uImrEfhnyVveI=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY5PR12MB6369.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(4143699003)(11063799006)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261026140227099003)(261026121527099003)(261028144727099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?36O7bKBgq+M4nVIVCInQIC7sVwsty9sRpxoFABvs/rAnQbgsDKhkhOJb09r1?=
 =?us-ascii?Q?4WedUFhxhQtJTeZw+C/eTLmoDKs5uLMfQrpPxmqqr6hV5j8KZAFSZCXLAab0?=
 =?us-ascii?Q?7jflKFRDBAbi8nmj8DR0lYmRVSFB7TugwJJeX45TQaO4HcJJ2GDDL3lPh7bV?=
 =?us-ascii?Q?6detbieQQVtYEDlG+u/XmxLxd1HFldv2ZZXFvF0PPbHn348AK+EJwCXg2r+z?=
 =?us-ascii?Q?jmFESm7zi00js5azfk4mOk7xy9LCbs3wDSQp1tjRRJaZAXPPrECPjbJ8RNYU?=
 =?us-ascii?Q?4MEi2SNPC2t8vyz9R0BVexKL7EhVyqdQOObNRwXgbeuosloopSXjTLUdxVbt?=
 =?us-ascii?Q?LdUhWNWF82tnr7GcCSdqILIQOQR2T0MYzZWNyJwQdviFoFlKLHHUAEzemHEB?=
 =?us-ascii?Q?A8eGpwI5N+KKIQAeh0WiE9XqUG/cQ5tSL60VI+KC/+33DR9Rv7jaRiDQBLb9?=
 =?us-ascii?Q?pgsphb6cP+Q7EHBsK41AgC2V+d3al5DufFhgdXN9E1YvUbv0W0B2Oqhy7unw?=
 =?us-ascii?Q?rOivMRsllcKBTfF8TuuOD22F2efomyvA8bGea+H3lKXVuAGDyiz2qRJH77Q/?=
 =?us-ascii?Q?KAZ7HDcGcLYX6/M7pMIuVlDIagJ/cPu0ZIGXHwdN8C1I4pBuYCiRTmBbQbgX?=
 =?us-ascii?Q?MDKJXbNG3EOQWhaKHbz613jupT99Yg7yUYwgpjQ262C31EMisMPC3Zi0yuMc?=
 =?us-ascii?Q?3dC98leORjGXx7G5iYlv74om/5cXkFI1xShg3UU9Hc78VJ9zqT3QpQP1irAl?=
 =?us-ascii?Q?N26SZaHNU71eY0OtQ1/1LyAwgm2EHhO3ad8aZ3RqH8hYxo2nPjIT8T678nm0?=
 =?us-ascii?Q?U3u2/3vGbEfD5NIhi+lPsCfIP85CSdVFQy+dGInv/s6D+IshF7KlpIRHphIk?=
 =?us-ascii?Q?yD3dxLaGvQB+PHHTD754f4LOFF9HkkXuFQULd+AvJBlgb2MwcnyEROOEckGb?=
 =?us-ascii?Q?4c0DcLRZRD9lqiOr0FZnKaaKSnxCljSQlvLVnrRjhjzDuxyap4RWVhi42YgJ?=
 =?us-ascii?Q?SaaCG/8n9hOXjLVJHiJyBIO/ZhB9f/03ofgT7SJg5huXQp9R7XVd4fk28DnY?=
 =?us-ascii?Q?PU0N/zlbKjo/obPvJaGmJDb9CTGMEzj6mTU8ze+eYrysgv5WbjzdzgInQExV?=
 =?us-ascii?Q?GU3ycinlzolXGJ/a7eoq0iVtAdFpc8fMLBhfVbhiWU6xvQhbA06vI77OwElf?=
 =?us-ascii?Q?QrYmLRv3bEqst4yhkvrFQF4cQW5H6ICbVMv5cjje+G5ChdrqUG7mCVGGuHsw?=
 =?us-ascii?Q?a38aPXD50TrEmQ/aoaSAMomqXEe/+G69Ay2cvXyKxJidnk5/GdIowCSJ1WBp?=
 =?us-ascii?Q?1HSPiBUlRSP8sMYy6rhF1DWeuG+YbhhFpenel+gkBLcGF1s4wIZNORnGFSbQ?=
 =?us-ascii?Q?LaOC81t2v19232sKCKPABibNZ8b0YxU/Dyyd3ZeP3ybt7e821Q76cIdz0I8V?=
 =?us-ascii?Q?I/jBz43bLBGXGRBU4YOJQ48e1kspEBQzDS6ofbF6zd1M1sHqXXHJ0hrtEyxF?=
 =?us-ascii?Q?YNIdHYe0jRzM31YmjiqieZjFoEIK6jO1dPlalBp4Rs9ZRf2D7eI9iA8VSMx8?=
 =?us-ascii?Q?0U6UG+XNO3Kq6kKz5t/1aIFhCzP5sqfyP+w309UNqC7GkPXNQcocIWBs2KPy?=
 =?us-ascii?Q?cdhM6sSFnVkGch9KY5zA6S6vmnw4VrvpsF7UWjLFNQYnu+NhW8DwMRkEC2Ud?=
 =?us-ascii?Q?k+OngjlDJRRem2o8Fe/gunV0rBs=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6369.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1ff4f03e-e534-48d5-686e-08df51b25365
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 02:57:25.4549 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: /1wg3l3UtxelJuG7bA0jvx0sI3vti+dUzWmN1OebS0yqW6iRuoeJNswWkUJHshrm
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHBPR12MB047581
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
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Public

This patch is :

 Reviewed-by: Yifan Zhang <yifan1.zhang@amd.com>

Best Regards,
Yifan

-----Original Message-----
From: Yuan, Perry <Perry.Yuan@amd.com>
Sent: Tuesday, December 1, 2026 5:00 PM
To: amd-gfx@lists.freedesktop.org
Cc: Deucher, Alexander <Alexander.Deucher@amd.com>; Koenig, Christian <Chri=
stian.Koenig@amd.com>; Zhang, Yifan <Yifan1.Zhang@amd.com>; Yuan, Perry <Pe=
rry.Yuan@amd.com>
Subject: [PATCH 2/3] drm/amdkfd: Fix leaked PTL disable request on process =
exit

When the last profiler releases its PTL disable request, KFD tries to enabl=
e PTL. If that fails, KFD restores the request so the owner can retry. At p=
rocess teardown, however, kfd_process_destroy_pdds() frees the owner immedi=
ately after the release. The restored request then has no owner. Subsequent=
 profiler sessions never drop the reference count to zero, and the profiler=
 bit blocks attempts to enable PTL via sysfs.

On the final release, report the enable error but do not restore the reques=
t. The next profiler release or sysfs enable can then retry the hardware op=
eration. Keep the existing rollback for explicit releases.

Fixes: dd61e27535a6 ("drm/amdkfd: Add PTL control IOCTL Option and unify re=
fcount logic")
Signed-off-by: Perry Yuan <perry.yuan@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c | 16 +++++++++-------
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h    |  3 +--
 drivers/gpu/drm/amd/amdkfd/kfd_process.c |  2 +-
 3 files changed, 11 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c b/drivers/gpu/drm/amd=
/amdkfd/kfd_chardev.c
index ae5b430a0031..43cb0af5e527 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
@@ -1882,8 +1882,7 @@ int kfd_ptl_disable_request(struct kfd_process_device=
 *pdd,
        return ret;
 }

-int kfd_ptl_disable_release(struct kfd_process_device *pdd,
-               struct kfd_process *p)
+int kfd_ptl_disable_release(struct kfd_process_device *pdd, bool final)
 {
        struct amdgpu_device *adev =3D pdd->dev->adev;
        struct amdgpu_ptl *ptl =3D &adev->psp.ptl; @@ -1901,10 +1900,13 @@ =
int kfd_ptl_disable_release(struct kfd_process_device *pdd,
                clear_bit(AMDGPU_PTL_DISABLE_PROFILER, ptl->disable_bitmap)=
;
                ret =3D kfd_ptl_control(pdd, true);
                if (ret) {
-                       atomic_inc(&ptl->disable_ref);
-                       set_bit(AMDGPU_PTL_DISABLE_PROFILER, ptl->disable_b=
itmap);
                        dev_warn(adev->dev, "Failed to enable PTL on releas=
e: %d\n", ret);
-                       goto out;
+                       /* Only a live pdd can retry the release. */
+                       if (!final) {
+                               atomic_inc(&ptl->disable_ref);
+                               set_bit(AMDGPU_PTL_DISABLE_PROFILER, ptl->d=
isable_bitmap);
+                               goto out;
+                       }
                }
        }
        pdd->ptl_disable_req =3D false;
@@ -1930,7 +1932,7 @@ static int kfd_profiler_ptl_control(struct kfd_proces=
s *p,
        if (args->enable =3D=3D 0)
                ret =3D kfd_ptl_disable_request(pdd, p);
        else
-               ret =3D kfd_ptl_disable_release(pdd, p);
+               ret =3D kfd_ptl_disable_release(pdd, false);

        return ret;
 }
@@ -3444,7 +3446,7 @@ static inline int profile_lock_device(struct kfd_proc=
ess *p,
                up_read(&kfd->adev->reset_domain->sem);

                if (ptl->hw_supported_state =3D=3D AMDGPU_PTL_HW_SUPPORTED)=
 {
-                       status =3D kfd_ptl_disable_release(pdd, p);
+                       status =3D kfd_ptl_disable_release(pdd, false);
                        if (status)
                                dev_err(kfd_device,
                                                "Failed to unlock device %d=
 for profiling, error %d\n", diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_pr=
iv.h b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
index 8eac086aa108..4950a8b9d162 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
@@ -1661,8 +1661,7 @@ static inline bool kfd_is_first_node(struct kfd_node =
*node)
 /* PTL support */
 int kfd_ptl_disable_request(struct kfd_process_device *pdd,
                struct kfd_process *p);
-int kfd_ptl_disable_release(struct kfd_process_device *pdd,
-               struct kfd_process *p);
+int kfd_ptl_disable_release(struct kfd_process_device *pdd, bool
+final);

 /* Debugfs */
 #if defined(CONFIG_DEBUG_FS)
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd=
/amdkfd/kfd_process.c
index 5dc657f32d38..a5ec822077b6 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -1258,7 +1258,7 @@ static void kfd_process_destroy_pdds(struct kfd_proce=
ss *p)
                kfd_process_profiler_release(p, pdd);

                if (pdd->ptl_disable_req)
-                       kfd_ptl_disable_release(pdd, p);
+                       kfd_ptl_disable_release(pdd, true);

                kfd_process_device_destroy_cwsr_dgpu(pdd);
                kfd_process_device_destroy_ib_mem(pdd);
--
2.34.1

