Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF371606A33E
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 20:59:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=0HP2sqxP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 82AF911227C;
	Tue, 15 Dec 2026 20:59:14 +0000 (UTC)
Received: from SN4PR2101CU001.outbound.protection.outlook.com
 (mail-southcentralusazon11012039.outbound.protection.outlook.com
 [40.93.195.39])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B7E1710E21C
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 20:59:08 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=nSZ7bsIkNTLoq/Ugmn1krzXI20IAWv++V9nGKqaF1SrftyDukD/O3FVKsZ1OmuaKB0/QWKYZ8Oce4anf8WX5MdnyG1oWdwXNOv0TOYT0RqXhQ8gc0saYshAjxvoNHNvQ8eVtfc5ihUvYYssSyaRNZQlf+lW0Z7pxQxiQBmhvPNy1msaLG2gjEgR/Zjsvd2S0uOuDBlWp0KPkreTuD5rqwJiO1Uum78fVbxVsPj4/LyfzO9sVmlTCFaGdDK8o1dl4ji2eOJ/CcayIHQrphV2ZgPBBWPump/oxN1PcZ23rUg4bAEV+qtgJr/oEADvZtJ5BbK3BGAo0wC2gvaSw/btC0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6d2t9DPvMx0bQ4Ju6EAe2aT6K8cg3JNcgGSX3FA6hcA=;
 b=bn7gZcPMsv+nqkSIq6aM2skjfTtQr9crae96SYXvPSas7P1ZQVOrMTXdDFe51EB54ED6VroxteOISPEXkSzgHXfm+DieUFRIzPiBwntOzk3ZqkQwku5Vs/vCHYSn/McOn7uUGnpheAB4ItO7DaCa11bQrH4CWvcFoBXiqIh/BykIRe4WNK1eXt1irQFtO4OuASQ0UqUXu0mFY2ko7mqVkzJ4ejkSQrsNcseekxbpp681kpj/tlSYu8TuREJFTI0WzBxAQheaO6+ULXWWOnbRb0JuEMzG50BQzVlPXgLDfiNRvwqbOPEq4lxchxhHQ/cAUY42E/5uty+vOWQllNGPVg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6d2t9DPvMx0bQ4Ju6EAe2aT6K8cg3JNcgGSX3FA6hcA=;
 b=0HP2sqxPKxkNsVuhMoTzgnDuNClJk3tcba1E5PCUMEWMm5jWZ7jJOBQHuDWxL+ZScNDNCFHD1sCQz1caoY3AF7hFXFLEXN39EDulXFG2OwNubwe1hUQz0dKTzjLY+utNQdOLOhG5IiMqQjONrzQhvLMAYIezCwWbkxCEUnocSLs=
Received: from SAWPR12MB999316.namprd12.prod.outlook.com
 (2603:10b6:806:55f::7) by SA1PR12MB8117.namprd12.prod.outlook.com
 (2603:10b6:806:334::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 15 Dec
 2026 20:59:05 +0000
Received: from SAWPR12MB999316.namprd12.prod.outlook.com
 ([fe80::8f6b:daf:bb2:8133]) by SAWPR12MB999316.namprd12.prod.outlook.com
 ([fe80::8f6b:daf:bb2:8133%6]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 20:59:05 +0000
From: "Shetaia, Amir" <Amir.Shetaia@amd.com>
To: "He, Siwei" <Siwei.He@amd.com>, "amd-gfx@lists.freedesktop.org"
 <amd-gfx@lists.freedesktop.org>
CC: "Joshi, Mukul" <Mukul.Joshi@amd.com>
Subject: RE: [PATCH] drm/amdkfd: Reject write faults on GPU read-only SVM
 ranges
Thread-Topic: [PATCH] drm/amdkfd: Reject write faults on GPU read-only SVM
 ranges
Thread-Index: AQHdjNXu/InN5hH50kmTe6n3L6+l5LdelBZQ
Date: Tue, 15 Dec 2026 20:59:05 +0000
Message-ID: <SAWPR12MB999316A8AF4264B01AD967E6CF875F2@SAWPR12MB999316.namprd12.prod.outlook.com>
References: <20261215205003.2256447-1-siwei.he@amd.com>
In-Reply-To: <20261215205003.2256447-1-siwei.he@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-15T20:57:22.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SAWPR12MB999316:EE_|SA1PR12MB8117:EE_
x-ms-office365-filtering-correlation-id: f51e0a73-c9cf-4dcb-33a2-08df5aee4127
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|22082099003|18002099003|38070700021|10067099003|261021121427099003|261021123027099003|261026121527099003|261009223027099003|261102123227099003|261022105027099003|261026140227099003|261028144727099003|11063799006|56012099006;
x-microsoft-antispam-message-info: sNh/Umsug5ZL1SEuwWOLEUtRpfiVH7/nblAodM+Mlq66+rGcReA6xz2Y4ZVZOBuTuOH6BeDFQBw6d7pWrZtv5sTUXdTxLFpSbauARJGX+KOCLnxdXRLwf4Cd8UNpzkZoq6M/mn+oDLAzeDcHVb4CMQRIPjSoUc4CxcrT5uBulImui5H2rcwdlKxlf+/t36XEjY8pY4KW+AzAperSG1/tRIRS7fxeXVNcg3RBszgI0+d4Ltp+XUEkU0x516R+rlnJ7Vr1Fph60+rEwSFHNLevkjXjSeANjQGjxZXPGHpRbsts+qL+Mw4atof03lDQNIczvX4/eJsLd+/9SLcz4teHLs7jK2+DDW+Kwa87dpTQBQdXne6qlimfIS9LoS8ceO3j2SPPx1QOja/aD4IMNYx8SC3k1trQk0YxXtXv2/jmZhtKQpkPvsMUQ5dGJLOuo4Dol7/p18K8qk5WP8bqEZWwK8yB51grp/x5RjPir531jOSVVuz4gOV/0GUBtLZ4l+l7/HttDLaCu35dqAn0LLvw668qBPl7758yipYiQeDEzbx3FvQpQsFRiEO8AayAG8lakabYM+A64HZy9GuHZAMObehqbaFw0n81NIE/O6CPgTCatGPh98p1wqmCTE6SMyTtum2W/HkYUd9KB6V7x04it5NBHoPPRccVUt4eRefH5wYumlxGqa+63oJTLXo+iPAqhLS9qNuaulyslaBxq3kqTwsAadlnJpFhn70l4Sxid68=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SAWPR12MB999316.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(261021121427099003)(261021123027099003)(261026121527099003)(261009223027099003)(261102123227099003)(261022105027099003)(261026140227099003)(261028144727099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?0/LvKs/DxEaP2OMxNDBFYwhDGzwjlt9VXSgSQJiD2A+49nJvQWbP4PUZyl?=
 =?iso-8859-1?Q?kX4gRbH69jFuXeIPj1f2LzmRpcAS5qRYTdPSp//DQ/WCYwPHwSVZBigY+2?=
 =?iso-8859-1?Q?iKx2HSfEnhCPf30U7tGhN9By5aUmHC8Bikh0aing/UwRLSs4zVhk9pJvB9?=
 =?iso-8859-1?Q?N28j29O//+vcVSzirsei9wr0LvZfHm/oPVQwRzihRNiLsgDdjozjRzTy7n?=
 =?iso-8859-1?Q?4mj0nUYW0FkxuyB0vxxX/JDK0M8NFHnY2DURm/9cC3zqMBMCXf/2lokDif?=
 =?iso-8859-1?Q?r68lcfDCtZwXg5P+gGAPA+URijJGTwgDoMfyenHqwxcB9lP+KRV6H3rHDy?=
 =?iso-8859-1?Q?H4vNDTWLHu7NZwr9ACBQZqglx9y/cwuqSSwfubwSvEgEB0hlotshlHtkdM?=
 =?iso-8859-1?Q?HkLhNY1qrfmVTYQz9jahoBPqk9RSenrXQ2ZKolEFWrDJ9l8yQU5qhngNHt?=
 =?iso-8859-1?Q?STng37VsqihEd4v+otoYAAhmowW1smXOfkeRfH1vmRjl55P2Gkg82NHa6f?=
 =?iso-8859-1?Q?JSXFBsQX+FIeazm3q38pJwMGdtgTcwBJgRvAE/dJLhQiPKwIOnkRlkus6N?=
 =?iso-8859-1?Q?mOXJ2Y8AM/14YPQep/9WkC9SFy+ZIgOyTD69//74EAHVymOalxx9lgh4v2?=
 =?iso-8859-1?Q?qf9MlgrYLVRPvdmzdV+vN5zOvFgqRvinXjx7PPybdLVIVFhRD6R3e0ADVt?=
 =?iso-8859-1?Q?GMqVOl9I3b1wf9EKVVxiZFIQ9+rUsZ+Z609dtGyryGBSiUGKsLdr5kwmm/?=
 =?iso-8859-1?Q?uaLFpIowyVFj/42M5SA4tt2ixAe0WJdYe2cYfxInJuHrxws0fLN7uLMsJG?=
 =?iso-8859-1?Q?rwqmgzRmPmELcK57nl7Q5HzTquB/wbgQ6/uod+jOs4r9RYwGSUOXrZXVST?=
 =?iso-8859-1?Q?lebZo+XNoo72IT5zE9MCZLdvrwimJu83R8+fQOheapP4CJP63VacpXZQrm?=
 =?iso-8859-1?Q?g9IiaB3uW9aPyuDww/ZycpRM6hpdOacp0vI3PgQ+HgTnTiuPgNY2ddYrED?=
 =?iso-8859-1?Q?XwRbQ4CaVruXyBRn6WXFCk1Arb3W619k9TUECeAzUpRs4xwaRxiqRLiS1J?=
 =?iso-8859-1?Q?EZba6dZFE9FqbFvpiVNizY9N2odTOvu4YpM+SP1d0UGBr3G2ByP+UOm3ov?=
 =?iso-8859-1?Q?4Uhsh3d1AVAV+OJPfQkr1cKfpXhn0W9Y0IZfIl/6NJu9ONZ2MQ4o17XvRt?=
 =?iso-8859-1?Q?hDmKLoz+EyR+Rxn/Ms+ZKzvpSvk8/efE1gpqpdVxkmL+sROdvskOJ16M7b?=
 =?iso-8859-1?Q?1sWizLlPUQTZwObrfDYezRl10bdSQpFYzE5qRwe2rHfmD8+DJIodPtrSep?=
 =?iso-8859-1?Q?MMVreQD/pnu/tnwqlAfQTqXw8hBLjpfVEBgSyWKtgqU1J83dBOagHyPqO8?=
 =?iso-8859-1?Q?jF/W1B2neLn/y9FZVX+1pMGspxEHIQrcTBwO+UF/o1fxf+2jyFyPXPubsx?=
 =?iso-8859-1?Q?ggs2vI+7QyPmONZAkpj9wRo5o1exonEenGBJg16zN9QihYrJVR7/T26pBL?=
 =?iso-8859-1?Q?RbMI8CYz4Q4ibCwoXnMmq5zczbamAgOUylxedWf6U+84WLVDbfqxKPTSz7?=
 =?iso-8859-1?Q?tU41xiMa3agGf32um8BOY51Fv+UTgXpjFSwP6relluGFMYUI58nZ+Jhlz+?=
 =?iso-8859-1?Q?nVIzyp6WWED2mSi6RlOOuOWfnr8U3/xuohSvycW6Rv/DoXyU+e42eJb5g3?=
 =?iso-8859-1?Q?sEPDwVCJwXsSnlrdPrhUR5Ub1Itp0iD/yURMbQOSHmL/f5021Nz30cW3SS?=
 =?iso-8859-1?Q?X2at3FZ/kYLNqVp7Vcc7ykRQetVrYhMTHkrRyXbQIU8w24?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SAWPR12MB999316.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f51e0a73-c9cf-4dcb-33a2-08df5aee4127
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 20:59:05.1518 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: pObk8iuCSg8Ku7eivmjQHRYU6wKa4lLWrb8ttGXRIZ5jrWfDUf9P1m75ftESdIZ8eV4g8Gi7GvR+PMUARKBh/Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB8117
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AMD General

LGTM
Please add
Fixes: ff891a2e6431 ("drm/amdkfd: check access permisson to restore retry f=
ault")
and cc Felix and Philip.
Reviewed-by: Amir Shetaia amir.shetaia@amd.com


-----Original Message-----
From: He, Siwei <Siwei.He@amd.com>
Sent: Tuesday, December 15, 2026 3:50 PM
To: amd-gfx@lists.freedesktop.org
Cc: He, Siwei <Siwei.He@amd.com>; Shetaia, Amir <Amir.Shetaia@amd.com>; Jos=
hi, Mukul <Mukul.Joshi@amd.com>
Subject: [PATCH] drm/amdkfd: Reject write faults on GPU read-only SVM range=
s

svm_range_restore_pages() checks CPU VMA permissions to determine whether a=
 GPU page fault is recoverable, but does not account for KFD_IOCTL_SVM_FLAG=
_GPU_RO.

When the CPU VMA is writable but the SVM range is GPU read-only, a GPU writ=
e fault is incorrectly considered recoverable. KFD reinstalls the same read=
-only PTE and reports successful recovery, causing the GPU to retry the wri=
te indefinitely.

Reject write faults on GPU read-only SVM ranges with -EPERM to allow the ex=
isting non-recoverable fault handling path to report the memory exception.

Signed-off-by: Siwei He <siwei.he@amd.com>
---
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c b/drivers/gpu/drm/amd/amd=
kfd/kfd_svm.c
index fe4e33e06a6a..d0bd3235231b 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
@@ -3144,12 +3144,17 @@ svm_range_count_fault(struct kfd_node *node, struct=
 kfd_process *p,  }

 static bool
-svm_fault_allowed(struct vm_area_struct *vma, bool write_fault)
+svm_fault_allowed(struct vm_area_struct *vma, struct svm_range *prange,
+                 bool write_fault)
 {
        unsigned long requested =3D VM_READ;

-       if (write_fault)
+       if (write_fault) {
+               if (prange->flags & KFD_IOCTL_SVM_FLAG_GPU_RO)
+                       return false;
+
                requested |=3D VM_WRITE;
+       }

        pr_debug("requested 0x%lx, vma permission flags 0x%lx\n", requested=
,
                vma->vm_flags);
@@ -3303,7 +3308,7 @@ svm_range_restore_pages(struct amdgpu_device *adev, u=
nsigned int pasid,
                goto out_unlock_range;
        }

-       if (!svm_fault_allowed(vma, write_fault)) {
+       if (!svm_fault_allowed(vma, prange, write_fault)) {
                pr_debug("fault addr 0x%llx no %s permission\n", addr,
                        write_fault ? "write" : "read");
                r =3D -EPERM;
--
2.43.0

