Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1944606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 08:45:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=FFLWQKa/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 49D4110E80A;
	Tue, 15 Dec 2026 08:45:10 +0000 (UTC)
Received: from CH5PR02CU005.outbound.protection.outlook.com
 (mail-northcentralusazon11012053.outbound.protection.outlook.com
 [40.107.200.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D8FDE10E590
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 08:45:03 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dnhHGWxkv/2ja1eRc3qaf5UmnesBPC/K9mBw70xo0MdbxKlJI8cko69r2EAUBG+QwRPqQmb85WDGb66MsRAlyv36Ne9h3hMS6/ZpSHs4sOZdMozFBJRLc3ZzMVn3V2FMfCZTpqQA/Y65RQiRutZ+w5EDGz0NqzeNj+GyQJ6Gg3YvfigBSWBiTXRmSp4qoo0cjy5InqvQVZ3/l7bUBw7gPX75CGMFRzAcccI4GPGN4u9hPC/eqmqi/JGvDMURSi+cxlDnWBZYjdVFu2F++lOlyZyzNIeGo/rxaQKLUalusEYUoh8GJw4XwPfeBhEvDl8HKgaPM591kK5LU+9XhoDZWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9U8Vs7uZYJDVJYxbWrTSCEMASsE0cWXon5uIJsugHdM=;
 b=la4hBGrFceXsNjXC8pkbXbnnutUG1x9aYda09zdB4Qc7FnUBnRUtEkGrhvMhZBHkeCQPL0BMXxcZY5areqALRxngB9IxdVEVo6p6RhA9OpUBRdEtJ0xjepJaagMj/2EAKSuYTQoRBY9KsUq6BwD+/0AmSLbPE3rFEPUurVNNq+Ir44cb5JKQVni3Ty1l2J+aGvLHyz7lmzDg+MIkS1zoD36CF+71ldGV6ezkOjZhHkylcAKn6+d247VN/YGgi9eJ/nELwwO4k9GdDTF2E6oBtPnn0NrDgvCNnEPml1Q4yN7NatZsHvuWPw7A8onO+H+uq3bb/OlOlS0+ZTgtggQqxg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9U8Vs7uZYJDVJYxbWrTSCEMASsE0cWXon5uIJsugHdM=;
 b=FFLWQKa/IpN7U13+5EWmwRNtmOIIpQA720jwOdrOq8muDBfPa/ngcKSyQQZcJwTOPJDwLCmbS/cRGYsXblCi2acVL4hlFS1tJM85MEsx9lCrr/RTaKzYJeiMXCk3EjrQ4bNbi1MwAMOWLJjDZqx8zweDkkhcVBlwHV1LqamdLdM=
Received: from PH0SPRMB0091.namprd12.prod.outlook.com (2603:10b6:510:2a3::9)
 by SJ0PR12MB7459.namprd12.prod.outlook.com (2603:10b6:a03:48d::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 08:45:00 +0000
Received: from PH0SPRMB0091.namprd12.prod.outlook.com
 ([fe80::6a7e:1c1f:2fec:2f46]) by PH0SPRMB0091.namprd12.prod.outlook.com
 ([fe80::6a7e:1c1f:2fec:2f46%6]) with mapi id 15.21.0688.013; Tue, 15 Dec 2026
 08:45:00 +0000
From: "Zhang, Yifan" <Yifan1.Zhang@amd.com>
To: "bhelgaas@google.com" <bhelgaas@google.com>, "Deucher, Alexander"
 <Alexander.Deucher@amd.com>
CC: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>,
 "linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "Deucher,
 Alexander" <Alexander.Deucher@amd.com>
Subject: RE: [PATCH v2] PCI: Avoid D3 in runtime PM for AMD gfx v12 PCIe
 switch upstream port
Thread-Topic: [PATCH v2] PCI: Avoid D3 in runtime PM for AMD gfx v12 PCIe
 switch upstream port
Thread-Index: AQHdhiUH3HPcPohr3U6qHZGnO1BNebdd1Fiw
Date: Tue, 15 Dec 2026 08:45:00 +0000
Message-ID: <PH0SPRMB00912111BB38EBB38B39F05EC15F2@PH0SPRMB0091.namprd12.prod.outlook.com>
References: <20261207082844.3937459-1-yifan1.zhang@amd.com>
In-Reply-To: <20261207082844.3937459-1-yifan1.zhang@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Enabled=True;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_SetDate=2026-12-15T08:43:49.0000000Z;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Name=AMD Public
 v26; MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_ContentBits=3;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Method=Privileged
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH0SPRMB0091:EE_|SJ0PR12MB7459:EE_
x-ms-office365-filtering-correlation-id: 2a423287-1de8-45bf-0dd3-08df5a87b474
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|376014|1800799024|366016|11063799006|56012099006|38070700021|22082099003|18002099003|261021121427099003|261102123227099003|261028144727099003|261009223027099003|261026121527099003|261022075727099003|261026140227099003|261022105027099003|10067099003;
x-microsoft-antispam-message-info: FHwDPDBYpoV60w7BK+hzHASS2qpfMorzajHyma27t7TWrnES95Jzxh0wcAcEs9LJtr5ADgzyPhhapl9h0WFVtj9sdgubK5M0NC8P3JmQzGjTrawBRLwk0ToTelBXNJIQa1NQHsDy1y4jCVou+UZPA0HiyKVuzOpv8Mfm+cXLD1ToEzywh+HnNxffZvKKGu2f9pysUaK7IqdSalnTAJBtX0g30BtqBmeh9cMuwkgvsrNpgBArZfAedm9pWSsyC2vbHY0oDXMoxv6c32kVIdosnD1dGH5F9qfHbfAbI5h7m6TOGbxLt9OX0NUCl0bQfGQ5C1Q9l+bQkMrjMBLq/nxrjjDylUt/ieoPXrQ1KRITQhYIo/AABcJJ9p30HxjMQbbkMVeIl1SOoK1sFi/AQhV7t7kxjmPpLsW9J4TjwUoiRr0dwvk9JaeT/hEmcXX7udN+KlFHPV4ydvQZSYG35Wg0B1oCUD3UtCr03wLuEEbIDo3cZlXFB6E+rlx72eNdv6ccWcs24ZD/sBm2dhFYcfox3eNLvDGeBe7HtxvDpqkgbSVH25GoP+akOQfQXBh7a5rzeHHTJOYpt2DuQxK7wR9ObA+lsk0U3u42s5S106q6Ja4vBzByeFnybOUBlRxC7vMr+qKIwKao5PYO5DAI4iFFYtfmJJ3m2t3NK38VxsvuHR/pEt0/I/5rZLrH+kTlScF/r4HaJ+hmk3K25B3nwirEmA8ir4qL6Tb29fklwsE52Vk=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0SPRMB0091.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(11063799006)(56012099006)(38070700021)(22082099003)(18002099003)(261021121427099003)(261102123227099003)(261028144727099003)(261009223027099003)(261026121527099003)(261022075727099003)(261026140227099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?n8O0OQ8hn1Q6LpufedyOxtO6KslEtfx3mFuaqrxDwSTRAB533jd/nDHNrZHw?=
 =?us-ascii?Q?8DFVzdIR4YBFOspxtURlg+fwJjcGw+ZHle7kF6e1M+zuQkLSxtD+RCbBy9/L?=
 =?us-ascii?Q?PWIu/CoGTXCQLQKDV/4mvj6DMFUBt8IyAxAbH07MCQdalmh+c4gnWcF7p5wo?=
 =?us-ascii?Q?tpuDGUc7vt42iuT5XxIZSWW5eCPmM04VjpTa0QW37YaEizYP1apfpMpu4SIN?=
 =?us-ascii?Q?1wYP8VQsGoIHZHD0SBx+UbM8b74OfUJlQtGs3oLmeQhFkymimjdH22zcKvWW?=
 =?us-ascii?Q?+1lfUqOpSeoPCJr5pahXjzsnf0fRufo8jClAF01XqrKOQr6MY2NTRXKFUejy?=
 =?us-ascii?Q?XCYrcEvidt7+RtjCte9+r7NMx5b+S1gTbOvX+MsOopI44z5XYLyRPHc8AVPn?=
 =?us-ascii?Q?5yu9o3xcqIXpV7au1Q3h4d5+ZdNb/Q/T9A680eAeZLRJad6D1apM8nj1hRx5?=
 =?us-ascii?Q?NkovXcpAZn3Kn38c3nP5gJhMKo/1C64d0siar+0coL7MQV3TCzbrGjSvvFST?=
 =?us-ascii?Q?206y3kGwrdPNaG0pZc2WrqiO5sQc/2mxOHaYpQuTHI8QThvv9VlEnVlk2Afc?=
 =?us-ascii?Q?0OyL4fYWCoAKr+bnKmnz/8IV93mikNKgoLbknbcPH63OStxZWIquJguMRguS?=
 =?us-ascii?Q?J28EHJXrJxqdRuXC07+G1uQvdPlxu9xIf4SiO7c0I1KnpBk/DmRXi2ztOHT2?=
 =?us-ascii?Q?hj/etqBWWf1vu/CsmTEt3EE7uavROOIG1oH4k9rTDRukEq3NFnifkuKhTIsA?=
 =?us-ascii?Q?ujTIfiA/BU4ip+GP6J25iemdNc6Ap6V7HxOTRGVjHCSPfjazB0IJ9P/55Syw?=
 =?us-ascii?Q?EzhUAcyCP3mIpe91DN7f5iyJEDW8WRchl63tf0GwaG3cL+weG4u2KXT9Sukj?=
 =?us-ascii?Q?ekauBXZ08gZOBeptEahVwr1TVc8N+U2uIG2ixLxLAQwug1hjIrwCv4KkUgIz?=
 =?us-ascii?Q?G4WlUakZp/kX/vbvxlnFS3jYNGcx30rNlYo+4Ciu4wlNVZi/pUv+nrJEbrMe?=
 =?us-ascii?Q?Mi11l/8FirRkqZYFGg/HE0KQD5eMlBp8/kINjAA11OijApt2JZk9I/0eN0xv?=
 =?us-ascii?Q?OFrDQW0EktYPaL//oFTqsoDTcitWfZF0dFpLHjkuD3rbiue1tHcHdw/IEI8D?=
 =?us-ascii?Q?Lq3gtHehBXC1iKp6BOvkFuEi87HhafVXpTlRqD0F+v/FfKo7S8GOVYTZ/VCN?=
 =?us-ascii?Q?+xCrIqozCxfHbD3sZU03w2wMa8ZjiVsyso2lpTtR4XHJGSYJyUVyla18jM01?=
 =?us-ascii?Q?jvYF7nBHO2ygzvKaYub4ujhxSVWjF0cyqTRCscz0G0Oyai2fYdlMpvquz1w9?=
 =?us-ascii?Q?D4/LmgSvaqOHqF8dUPni+Sxzh4B+IWC3F9zQrOFcwWP6cRPSRlRdyCAmX2sg?=
 =?us-ascii?Q?6n2Cqj9nE0YRz5xm8QbLzqyVs09ad4O+1SRtPZMQAkJxx3m4LCtlBStaTTOo?=
 =?us-ascii?Q?6Gx8Jwz7+44bg+DU7p4DdPll49Kl3lJAY+4Rra32dBsvlHDEp7JGU9WcSOMq?=
 =?us-ascii?Q?H4hvIiCJ7nU+hYLzdxxFwgyHuRY0Erq1/vQEcdyUeNZdxf8PAVo4mouPlXpz?=
 =?us-ascii?Q?8uEBnSpgQjx0KLFhgn6Kj8V+mdFlKzHrLWysTrza16NdVbm8eLJjwGEKNGln?=
 =?us-ascii?Q?BWR9eM5fEXRcnjOfEcMv52j5k7GBipzbJrllyj1SCNGgZ04UHhQTgWi6gyCV?=
 =?us-ascii?Q?LvnMJws6fd8S830l8s7NN9ItdeOKB8Pe93Xfj0XhKumk5MkF?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH0SPRMB0091.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2a423287-1de8-45bf-0dd3-08df5a87b474
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 08:45:00.4449 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: POpJ9WZDrobwcfrJncl+CMj6zSacNvzKlqQytA5GwxFoqGTZ0lxRuIZphHwyIwY2
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB7459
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
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Public

Ping

-----Original Message-----
From: Zhang, Yifan <Yifan1.Zhang@amd.com>
Sent: Monday, December 7, 2026 4:29 PM
To: bhelgaas@google.com; Deucher, Alexander <Alexander.Deucher@amd.com>
Cc: amd-gfx@lists.freedesktop.org; linux-pci@vger.kernel.org; linux-kernel@=
vger.kernel.org; Zhang, Yifan <Yifan1.Zhang@amd.com>; Deucher, Alexander <A=
lexander.Deucher@amd.com>
Subject: [PATCH v2] PCI: Avoid D3 in runtime PM for AMD gfx v12 PCIe switch=
 upstream port

The PHY of the PCIe switch on AMD gfx v12 graphics cards cannot lock fast e=
nough when the link above the switch upstream port [1002:1478] exits L1.  T=
he link enters L1 whenever that port is in D3hot and exits it for any traff=
ic, so putting the port into D3hot can hang the system.

Do not put the port into D3 at runtime.  It can still runtime suspend:
the PCI core then saves its config space and sets up wakeup as usual, but l=
eaves it in D0. System suspend is not affected due to different power seque=
nce and still uses D3.

Signed-off-by: Yifan Zhang <yifan1.zhang@amd.com>
Reviewed-by: Alex Deucher <alexander.deucher@amd.com>
---
 drivers/pci/quirks.c | 57 ++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)

diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c index b09f27f7846f=
..b83f8c077544 100644
--- a/drivers/pci/quirks.c
+++ b/drivers/pci/quirks.c
@@ -2085,6 +2085,63 @@ DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_AMD, 0x15e0, q=
uirk_ryzen_xhci_d3hot);  DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_AMD, 0x15e1,=
 quirk_ryzen_xhci_d3hot);  DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_AMD, 0x163=
9, quirk_ryzen_xhci_d3hot);

+/*
+ * The PHY of the PCIe switch on AMD gfx v12 graphics cards cannot lock
+fast
+ * enough when the link above the switch upstream port [1002:1478] exits L=
1.
+ * The link enters L1 whenever that port is in D3hot and exits it for
+any
+ * traffic, so putting the port into D3hot can hang the system.
+ *
+ * Do not put the port into D3 at runtime.  It can still runtime
+suspend: the
+ * PCI core then saves its config space and sets up wakeup as usual,
+but
+ * leaves it in D0.  System suspend is not affected and still uses D3.
+ *
+ * The switch has the same device ID on all Navi cards, so the affected
+ones
+ * are identified by the major and minor revision of the port, which
+are the
+ * upper and lower nibble of the PCI Revision ID.
+ */
+#define AMD_NAVI_SWUS_REV_MAJOR                GENMASK(7, 4)
+#define AMD_NAVI_SWUS_REV_MINOR                GENMASK(3, 0)
+
+static bool quirk_amd_gfx12_swus_match(struct pci_dev *pdev) {
+       u8 major =3D FIELD_GET(AMD_NAVI_SWUS_REV_MAJOR, pdev->revision);
+       u8 minor =3D FIELD_GET(AMD_NAVI_SWUS_REV_MINOR, pdev->revision);
+
+       /* gfx v12 sw.us revision id 2.4 - 2.5 */
+       return major =3D=3D 2 && minor >=3D 4 && minor <=3D 5; }
+
+/* Only log that the quirk applies, the suspend fixup below handles the
+flag */ static void quirk_amd_gfx12_swus_no_d3(struct pci_dev *pdev) {
+       if (!quirk_amd_gfx12_swus_match(pdev))
+               return;
+
+       pci_info(pdev,
+                "Switch upstream port (rev %lu.%lu), disabling runtime D3\=
n",
+                FIELD_GET(AMD_NAVI_SWUS_REV_MAJOR, pdev->revision),
+                FIELD_GET(AMD_NAVI_SWUS_REV_MINOR, pdev->revision)); }
+DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_ATI, 0x1478,
+quirk_amd_gfx12_swus_no_d3);
+
+/*
+ * pci_fixup_suspend runs before the PCI core selects the power state,
+for
+ * runtime suspend as well as for system suspend.  Keep the port out of
+D3
+ * only for the former.
+ */
+static void quirk_amd_gfx12_swus_suspend(struct pci_dev *pdev) {
+       if (!quirk_amd_gfx12_swus_match(pdev))
+               return;
+
+       if (pm_suspend_in_progress())
+               pdev->dev_flags &=3D ~PCI_DEV_FLAGS_NO_D3;
+       else
+               pdev->dev_flags |=3D PCI_DEV_FLAGS_NO_D3; }
+DECLARE_PCI_FIXUP_SUSPEND(PCI_VENDOR_ID_ATI, 0x1478,
+                         quirk_amd_gfx12_swus_suspend);
+
 #ifdef CONFIG_X86_IO_APIC
 static int dmi_disable_ioapicreroute(const struct dmi_system_id *d)  {
--
2.53.0

