Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A87E9606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 29 Dec 2026 09:22:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=LBpO3InB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3A58010EA68;
	Tue, 29 Dec 2026 09:22:35 +0000 (UTC)
Received: from SN4PR0501CU005.outbound.protection.outlook.com
 (mail-southcentralusazon11011050.outbound.protection.outlook.com
 [40.93.194.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 08AEB10E1A3
 for <amd-gfx@lists.freedesktop.org>; Tue, 29 Dec 2026 09:22:29 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZnjgDVBGYBTfw5YNkhjyVXFiyLjSrqfvxMmXepukLxShnpwXja00AUJE2HQraAIBPDyABCu0PKTSBv8V30vXdjMwnrRKaG5R+b1WzIXGt4ORB2ESJyIYOTUtfdyf9AEEi4a5RJ+zkSiObru+74/nwp2jiaRSS56ozg4o/4kp+Nx9FrCZVZeuLZE0IftGSp0zXMOyYQtFJ+gnD0fbsbkJOsFf1Sg+UurS6hp000OY+aB/2F917yhjTEeUrsOTXuZzaG2pD2miDEbY6ijgoM+/AO2v+ZuqkMVCK86adTM09jNwInd5is390OBYi+zL3oYNLGWR/3GqbRZTe9G0D7zrEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Gyqcdfm+LwqHcAXbDnXZTaN4xHqyBjqzYKHXOvGFRoU=;
 b=ENjR5WIkYGIHXIY/LqfDpiCWfNYjSjs+0FTfNDvv52OrSfgnXIe1bQHz8f3g1Da5jYUB4qRqtVyBWlqvyOnGn/EplwtDuaitohl+A7KTuN4ZYuRALQgCl3dfb97ZunzhzuVtlSu9hHsWnOpB0/32CpiAzHzye47rSMSagme1g3E/w3alIevC4ZUJ8By0LcBUJ2N1q5xth/FyCKpTSyZWdsoAyheKkkW8SrQafSK7ljn/TUFBb5+57490mGbgut5+xIsel/8bhZwc7mslf2PIvkp1pZgOXL/C9qHDM3gzUVMG48uIQWUkjlPbY8zbVM20DF8ytaJnEy8faT9f8MUxvg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Gyqcdfm+LwqHcAXbDnXZTaN4xHqyBjqzYKHXOvGFRoU=;
 b=LBpO3InBpCtsalmDlxQz9wGwHlLMXHII6VIFUAtVC/JLhBHbVI1r7ABuYod8waFYv4umtXBsWmv4VGcwmPueIwewCGMwp3lu5RAQsdJ9KguTXorFm5o40QnOsaFoSepJLkaQDO1+G2H8NZX6ewgDQeFdg2Vfhy7O/53+737+Gvs=
Received: from BN7PPFFF39339DD.namprd12.prod.outlook.com
 (2603:10b6:40f:fc02::6eb) by PH7PR12MB6737.namprd12.prod.outlook.com
 (2603:10b6:510:1a8::13) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Tue, 29 Dec
 2026 09:22:24 +0000
Received: from BN7PPFFF39339DD.namprd12.prod.outlook.com
 ([fe80::d25f:fba9:d233:3bf7]) by BN7PPFFF39339DD.namprd12.prod.outlook.com
 ([fe80::d25f:fba9:d233:3bf7%7]) with mapi id 15.21.0755.013; Tue, 29 Dec 2026
 09:22:24 +0000
From: "Zhang, Hawking" <Hawking.Zhang@amd.com>
To: "Chai, Thomas" <YiPeng.Chai@amd.com>, "amd-gfx@lists.freedesktop.org"
 <amd-gfx@lists.freedesktop.org>
CC: "Zhou1, Tao" <Tao.Zhou1@amd.com>, "Li, Candice" <Candice.Li@amd.com>,
 "Yang, Stanley" <Stanley.Yang@amd.com>, "Liu, Xiang(Dean)"
 <Xiang.Liu@amd.com>, "Zhou1, Tao" <Tao.Zhou1@amd.com>
Subject: RE: [PATCH 22/38] drm/amd/ras: lay out ACA v5 CPU CPER registers
 starting at CTL
Thread-Topic: [PATCH 22/38] drm/amd/ras: lay out ACA v5 CPU CPER registers
 starting at CTL
Thread-Index: AQHdlna3nnm+gJ8uvUqXdD9/o9xhGLdzvzPQ
Date: Tue, 29 Dec 2026 09:22:24 +0000
Message-ID: <BN7PPFFF39339DDA27A731DE4AF3310C16FFC21A@BN7PPFFF39339DD.namprd12.prod.outlook.com>
References: <20261228025136.2488454-1-YiPeng.Chai@amd.com>
 <20261228025136.2488454-22-YiPeng.Chai@amd.com>
In-Reply-To: <20261228025136.2488454-22-YiPeng.Chai@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-29T09:22:02.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BN7PPFFF39339DD:EE_|PH7PR12MB6737:EE_
x-ms-office365-filtering-correlation-id: 8a88fa3c-2713-4249-4e19-08df658d3fe7
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|261223233116899003|366016|23010399003|376014|1800799024|11063799006|4143699003|56012099006|261009223027099003|6133799003|3023799007|38070700021|18002099003|22082099003|261026130827099003|261026140227099003|261022115727099003|261102123227099003|261028144727099003|261026121527099003|261022113327099003|261021133027099003|261021130227099003|261021123027099003|261022105027099003|261021121427099003|261021135927099003|261022075727099003|261026135527099003|10067099003;
x-microsoft-antispam-message-info: VHhOkib6Ciz3fngjmzNLP/Q0/qZJ5k05XEQrGDDCHav4qSTHclBdhE5M18OxbuOjgRpSGBUlrBme3XiFD7TecT/qZE1D75zPZG/OS//0JGW3CgOQWXlqMsv1ZzxPJX/ROvfeS0uY3U1ZLTMZ9YLnEb+FqTziTu5Y1HVNvlqBo1ZuDO0wrJ7BRG7E5+CAWbgy4LwT1k+8xv+AT7+YbGIp3VBKWjHL/PtcJJNVw5bRcFwNshrvsP3PYcFOpzsapAuigV7BZWeHtwLTfElw5keTcb81V/M2UGNrluivYrU/wFdU324nRZA5asd8DaacQYPtgENtzy17b5WDX2NJwOe7QAcRQkvsyAi25xWPuPIK4R98LnHny+e4a8FYj8/gR/SCM/0BkHetWT7wytd7zTKBabFAQFOqUH5E9VIgW0sK7jmsRloNWyv39gWmECGnPKg8lOo8dSA6qTmj3ohlR5PkVjF8Qp+bDH+GhzvkjP+C4DUgFcet3i1goiyK+0u93d4iVFSZjP5/axYIx+ToXrjFB4yD0Zb9dEfxp/14HMtZiDCAmRm7MsNmPp1aSwCDQWVJ5Q6XTFojCa7Ua6lDE1mktXKQEg0w2Qss3HPpR5QGp3A+AhKYqeNRZ1NXZA8dmyq3GksCEGhQH4ERO1cW24tYJAls072n0uTaphI+RKz7C+L6ULruEUpnVkL1o0xtmQc5gn1q97YHYa5DcuFOVtB+vPWsBRey0oQshLW5/zGhdfU=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN7PPFFF39339DD.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(366016)(23010399003)(376014)(1800799024)(11063799006)(4143699003)(56012099006)(261009223027099003)(6133799003)(3023799007)(38070700021)(18002099003)(22082099003)(261026130827099003)(261026140227099003)(261022115727099003)(261102123227099003)(261028144727099003)(261026121527099003)(261022113327099003)(261021133027099003)(261021130227099003)(261021123027099003)(261022105027099003)(261021121427099003)(261021135927099003)(261022075727099003)(261026135527099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?Fseg0EPxrbfn/o0+DQ2XVPWK7tv0S8hZxhyGeFY5J46y2nR7uc7ffbddfDF3?=
 =?us-ascii?Q?EYpJI8rVvuuejXH1KLV1GPEoGv4OkOfvJPY+SZbfeauMS9hyuAA3Jzm9Snag?=
 =?us-ascii?Q?VaXmTig/QAZ2IUXnGyEUfZ0OAG9mLL3NgTaFm8abftCr+3opf1EPcC7Q2Q0e?=
 =?us-ascii?Q?5imiL+zFqbdAb6vJpw3A0qr9I2Obe9LNqES3eOc3Ummz9Cdv3rkOoPNxkC3f?=
 =?us-ascii?Q?KQV13YeguI3sdvAE0n6LjsvdMN0XafNH/yOhdnsY5xT+omKtpO7sZ4IJkuvC?=
 =?us-ascii?Q?sQlVlATEz47FulxtPfH1j1+UTQuE5/Ovs2bV/KWwQyP9gslUPzuFxI/6nC3Q?=
 =?us-ascii?Q?cjaqRbPIgFFV63DnaE20okJXCMGz+6g+TrMTcx4cbAOLXL4G8/26r5hKY4vQ?=
 =?us-ascii?Q?kvjs2XjlxwTJcAs1wMOfGKWbQjJA57iTz2ifMWI4Bdig1W1P2W8Z6cxzapYB?=
 =?us-ascii?Q?AtQ4qTKLG9RdDzdoESaTqq/qQA0tmAOBd4cd3WVy5MF/mYGWlPFdkAGEXaeA?=
 =?us-ascii?Q?u0Y/afEHQj6C3NBxR9VtAmhkUQpPAjEt6SxX8MNdQ5gyzNRS6V/6toIb8Qhw?=
 =?us-ascii?Q?AhWdq6+be3vir81Pl1O62A5bmE4ZN5Mxg4MmecMWUTiZ7OFhGmkEPXo+nIKz?=
 =?us-ascii?Q?a+lhd1rbFv7/Ejxj7RZQlzUqztN6wpjcJ2kytZ0fx31+kUIabjULCTUHi+uY?=
 =?us-ascii?Q?iN1cS0+TICDgCotZBVKP53dYCmW0euEIiyezL5yletC8NySuCoL4/hMQaxw/?=
 =?us-ascii?Q?XBD65sjIDZHIwsJ0bK9kLwwzv6G8oPBMMBlN9gDe9BPnnLbMtkB8tH8sJDu+?=
 =?us-ascii?Q?unWRlp/SBcZ3z3fiahsXzdE09OsomI/AyghjMXWZesr3T5dOuh4I5k4gGkOm?=
 =?us-ascii?Q?ON1nWL1uSCh9tugJF2vL8qOMi1m3D7rI0PjgUIWwhA8lSBjVMIPjYyP8LLOv?=
 =?us-ascii?Q?qs/iy5rNZJcHDCzTtPpwOr0xEbAODqmrFLVugHrbTQqzxeDlJOEMtJn/vrj5?=
 =?us-ascii?Q?Zf6CasP452blWQg1WJgTW6RKHX2iIPEDodhRqaX5gBmmQ5T+TZhEOluLoE/3?=
 =?us-ascii?Q?lnLA532APkNsYp7KlvioSoTyjcS/gYOuCbci6hDn1qhRKeF/domU1r7UCt1Y?=
 =?us-ascii?Q?qhoxJNuTPMdLB6/VSV94y8DicIttucw75tn6X47lKeS8dviafpBdfjAK5Mz+?=
 =?us-ascii?Q?aR3wINYihrbTTxD+a23gYkfeLg/FcwpeObHfPMDszdsxnK4Isug36BLeArGP?=
 =?us-ascii?Q?vz1J43/4dGXsTKabMYYmXmPb+5oOAk9GT8QJVVJSiJNUgN0kOvRneSjrbi5i?=
 =?us-ascii?Q?Ax3UjB8dVKvXj9jJuXBSwSeBPQWQAECmeBZihQ7U4om0DGauoDlm9KNN4gmt?=
 =?us-ascii?Q?VT8z80cfh/UdadC/pUujhi3Z1R2SfE+18vxdb1aB03Zhd6l7169vh7C7TkB1?=
 =?us-ascii?Q?Bvhz8J94vnqPZtudgz+qEih1c148AH34sLmx/tIydz2CEMc+mH+Abpz6R0d3?=
 =?us-ascii?Q?wNPLLaPe4sNie2OzZTJ5cFPBOGYZJFJf3YkB0AZEb8Ij2BIotUsc3tL++iyP?=
 =?us-ascii?Q?vO4GDMbCVtbQS7Q/x5ciX9sK0ir35CERk981Y6PUVOYlx0M30Ep37Xh40zEJ?=
 =?us-ascii?Q?5CLnQEiqKOcjvBGdYcZEcT+iqMopA5EcFdmOfaWtgWwNLuP2FDkjdMXOQyKi?=
 =?us-ascii?Q?JpK+L+1geX7pqbSjoROdt0wGRSNC51Ei61VRX6JseHRrzmxB?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BN7PPFFF39339DD.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8a88fa3c-2713-4249-4e19-08df658d3fe7
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Dec 2026 09:22:24.6583 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 4l0e4f+Tyrtrw8UdQMSo+LlmbfuzcwNLeow1cCQrt9knXUXkS0A7f+t6SjVjX5Sba8OYmXnvTey+oLuOiABA9A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6737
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AMD General

Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>

Regards,
Hawking
-----Original Message-----
From: Chai, Thomas <YiPeng.Chai@amd.com>
Sent: Monday, December 28, 2026 10:51 AM
To: amd-gfx@lists.freedesktop.org
Cc: Zhang, Hawking <Hawking.Zhang@amd.com>; Zhou1, Tao <Tao.Zhou1@amd.com>;=
 Li, Candice <Candice.Li@amd.com>; Yang, Stanley <Stanley.Yang@amd.com>; Li=
u, Xiang(Dean) <Xiang.Liu@amd.com>; Zhou1, Tao <Tao.Zhou1@amd.com>
Subject: [PATCH 22/38] drm/amd/ras: lay out ACA v5 CPU CPER registers start=
ing at CTL

From: Xiang Liu <xiang.liu@amd.com>

Fill the processor section register array of runtime and BERT CPU records w=
ith the same 16-entry order as the ACA v5 GPU sections: CTL, STATUS, ADDR, =
MISC0, CONFIG, IPID, SYND, DESTAT, DEADDR, MISC1, SYND1 and SYND2, with the=
 remaining slots zeroed. ACA v1 CPER output is unchanged.

Signed-off-by: Xiang Liu <xiang.liu@amd.com>
Acked-by: Tao Zhou <tao.zhou1@amd.com>
---
 drivers/gpu/drm/amd/ras/core/ras_cper.c      | 31 ++++++++++++++------
 drivers/gpu/drm/amd/ras/core/ras_cper.h      |  1 +
 drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c | 11 +++++--
 3 files changed, 31 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/amd/ras/core/ras_cper.c b/drivers/gpu/drm/amd/=
ras/core/ras_cper.c
index 6b196d6604cf..1fe4caad9faf 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_cper.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_cper.c
@@ -341,8 +341,19 @@ static void fill_processor_error_info(struct cper_proc=
essor_error_info *error_in
        error_info->check_info =3D ras_cper_ms_check_info(status);  }

-static int fill_section_processor(struct cper_section_processor *processor=
,
-               struct ras_log_info *log)
+static void cper_fill_proc_reg_dump(struct ras_core_context *ras_core,
+               u64 *reg_dump, const u64 *bank_regs)
+{
+       const struct ras_cper_ip_func *ip_func =3D ras_core->ras_cper.ip_fu=
nc;
+
+       if (ip_func && ip_func->fill_proc_reg_dump)
+               ip_func->fill_proc_reg_dump(reg_dump, bank_regs);
+       else
+               memcpy(reg_dump, bank_regs, RAS_CPER_ACA_REG_COUNT * sizeof=
(u64)); }
+
+static int fill_section_processor(struct ras_core_context *ras_core,
+               struct cper_section_processor *processor, struct ras_log_in=
fo *log)
 {
        const struct ras_cpu_mce *mce =3D &log->body.cpu_mce;
        u64 status =3D mce->regs[RAS_CPER_ACA_REG_STATUS];
@@ -360,7 +371,7 @@ static int fill_section_processor(struct cper_section_p=
rocessor *processor,
        processor->context.reg_arr_size =3D sizeof(processor->context.reg_d=
ump);
        processor->context.msr_addr =3D CPER_SMCA_MC0_CTL_MSR +
                (mce->bank * CPER_SMCA_BANK_STRIDE);
-       memcpy(processor->context.reg_dump, mce->regs, sizeof(mce->regs));
+       cper_fill_proc_reg_dump(ras_core, processor->context.reg_dump,
+mce->regs);

        return 0;
 }
@@ -382,10 +393,11 @@ static u16 cper_boot_reg_arr_size(const struct ras_bo=
ot_err_ctx *ctx)
                     sizeof_field(struct cper_processor_context, reg_dump))=
;  }

-static int fill_section_boot_processor(struct cper_section_processor *proc=
essor,
-               struct ras_log_info *log)
+static int fill_section_boot_processor(struct ras_core_context *ras_core,
+               struct cper_section_processor *processor, struct ras_log_in=
fo *log)
 {
        const struct ras_boot_err_ctx *ctx =3D &log->body.boot_err_ctx;
+       u64 regs[RAS_CPER_ACA_REG_COUNT] =3D { 0 };
        u64 status =3D ctx->regs[0];

        processor->processor.valid_bits =3D CPER_PROC_ERR_INFO_COUNT(1) | @=
@ -405,9 +417,10 @@ static int fill_section_boot_processor(struct cper_sect=
ion_processor *processor,
        processor->context.mm_reg_addr =3D ctx->mm_reg_addr;
        if (cper_boot_status_first(ctx)) {
                processor->context.msr_addr--;
-               memcpy(&processor->context.reg_dump[1], ctx->regs,
+               memcpy(&regs[ACA_REG_IDX__STATUS], ctx->regs,
                       min_t(size_t, ctx->reg_arr_size,
-                            sizeof(processor->context.reg_dump) - sizeof(u=
64)));
+                            sizeof(regs) - sizeof(regs[0])));
+               cper_fill_proc_reg_dump(ras_core, processor->context.reg_du=
mp, regs);
        } else {
                memcpy(processor->context.reg_dump, ctx->regs,
                       processor->context.reg_arr_size); @@ -576,7 +589,7 @=
@ static int cper_generate_boot_processor_records(struct ras_core_context *=
ras_cor
                        memset(record.descriptor.fru_text, 0,
                               sizeof(record.descriptor.fru_text));
                }
-               fill_section_boot_processor(&record.processor, &batch_logs[=
i]);
+               fill_section_boot_processor(ras_core, &record.processor,
+&batch_logs[i]);
                memcpy(buffer + offset, &record, record_size);
                offset +=3D record_size;
        }
@@ -641,7 +654,7 @@ static int cper_generate_runtime_processor_records(stru=
ct ras_core_context *ras_
                }
                cper_desc_set_latent(ras_core, &record.descriptor,
                                     status & CPER_MCA_STATUS_DEFERRED);
-               fill_section_processor(&record.processor, &batch_logs[i]);
+               fill_section_processor(ras_core, &record.processor, &batch_=
logs[i]);
                memcpy(buffer + (i * sizeof(record)), &record, sizeof(recor=
d));
        }

diff --git a/drivers/gpu/drm/amd/ras/core/ras_cper.h b/drivers/gpu/drm/amd/=
ras/core/ras_cper.h
index f1fa07f52aa1..7815e3a30983 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_cper.h
+++ b/drivers/gpu/drm/amd/ras/core/ras_cper.h
@@ -425,6 +425,7 @@ struct ras_cper_ip_func {
        void (*init_profile)(struct ras_cper_profile *profile);
        void (*fill_bank_ctx)(struct ras_boot_err_ctx *ctx, const u64 *bank=
_regs);
        enum ras_log_event (*get_bank_event)(const u64 *bank_regs);
+       void (*fill_proc_reg_dump)(u64 *reg_dump, const u64 *bank_regs);
 };

 struct ras_cper {
diff --git a/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c b/drivers/gpu/drm=
/amd/ras/core/ras_cper_v5_0.c
index bd573df39938..1e380e581b64 100644
--- a/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c
+++ b/drivers/gpu/drm/amd/ras/core/ras_cper_v5_0.c
@@ -151,10 +151,8 @@ static void cper_v5_0_fill_section_hdr(struct ras_core=
_context *ras_core,  }

 /* CTL_MASK and the TRANS* slots after SYND2 have no ACA v5 source */ -sta=
tic void cper_v5_0_fill_reg_dump(u64 *reg_dump, const u64 *bank_regs)
+static void cper_v5_0_pack_regs(u64 *reg_dump, const u64 *bank_regs)
 {
-       u64 synd, ipid;
-
        memset(reg_dump, 0, CPER_V5_0_REG_COUNT * sizeof(u64));
        memcpy(reg_dump, bank_regs, (ACA_REG_IDX__SYND + 1) * sizeof(u64));
        reg_dump[7] =3D bank_regs[ACA_REG_IDX__DESTAT]; @@ -162,7 +160,13 @=
@ static void cper_v5_0_fill_reg_dump(u64 *reg_dump, const u64 *bank_regs)
        reg_dump[9] =3D bank_regs[ACA_V5_REG_IDX__MISC1];
        reg_dump[10] =3D bank_regs[ACA_REG_IDX__SYND1];
        reg_dump[11] =3D bank_regs[ACA_REG_IDX__SYND2];
+}
+
+static void cper_v5_0_fill_reg_dump(u64 *reg_dump, const u64
+*bank_regs) {
+       u64 synd, ipid;

+       cper_v5_0_pack_regs(reg_dump, bank_regs);
        if (!aca_v5_0_restore_aggr_bank(bank_regs, &synd, &ipid))
                return;

@@ -254,4 +258,5 @@ const struct ras_cper_ip_func ras_cper_func_v5_0 =3D {
        .init_profile =3D cper_v5_0_init_profile,
        .fill_bank_ctx =3D cper_v5_0_fill_bank_ctx,
        .get_bank_event =3D cper_v5_0_get_bank_event,
+       .fill_proc_reg_dump =3D cper_v5_0_pack_regs,
 };
--
2.43.0

