Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51455606A322
	for <amd-gfx@archiver.kernel.org>; Sat,  5 Dec 2026 00:36:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=ArIF+SxD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DB73010E13C;
	Sat,  5 Dec 2026 00:36:23 +0000 (UTC)
Received: from CH1PR05CU001.outbound.protection.outlook.com
 (mail-northcentralusazon11010018.outbound.protection.outlook.com
 [52.101.193.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1DA9810E13C
 for <amd-gfx@lists.freedesktop.org>; Sat,  5 Dec 2026 00:36:17 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gfjt2caIOVJ3W2OI824LxKGzcwFmoUt4YT96ra+Q/hqd2zKBkpG957UAxMIIovVBFCpD2O51RWTWRto0zMsSSXZJwIfom37DCkBCYXTn80CZXIMyQiINdtOkVxnu46VCZ1TG2q5ZdfzUjl9NcflzSlbZ9DCVwsSr9EYKiC8kIT7jV9RKvMIyT4j8/OWgmWuj0QnfGlep4KipoK8B9O0fCjJwV8q3dw855T4A0IIKilYdVbn4qEFl/hpWEq4ZhrJ/mPALDpLePPImFBU525RMnr4S5wvis5aqS9S35ykTPL+baxJgilN0DdpVe2tC60Pnanw1PrJysCyg4w7PUHaVHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XWWWDjIvtKDxQg02bi+ylfW0RQ0qfsrvEqvUuMhRVZQ=;
 b=Bsc4CcATjJkGxG3T4z9QjQDc5Majr3oel9gj3AzyQ5fqD6iT2GToeFqcRNbhusJ1I6l4GKSUnL+TdaoUFgbeOxzDf67HzV1sItHElmZHi60Kbpzs42as1rxpgZob54hDv0Il7u2jWJ7VCjpOsvKHkkEaE1XgaB5jol+eBmBN/P60mpcl8QhPMUGjnM1Sq3d44EdVK6dpqMrxyOLhQ9y6Rhz2wvAqCnDLj3YBd9I96Yw9LfZP9O/JzXY5+EL7wnS4+T1FZdQBk1QlzN9F+GeZnb7L4sQpq5LUyjia5OTSINIL/6WGC8G+HYd0eJBeary2yH00JbclI2BqbjzO/jaN6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XWWWDjIvtKDxQg02bi+ylfW0RQ0qfsrvEqvUuMhRVZQ=;
 b=ArIF+SxDZmaaTHXWEnfnF4Asm5CE/aieVEOMw8KDZFsMdsuO3gXe5X7rL9stBk1H274uBKqEI0ciScoSzoWJs8C7ZxH/p07friX56LDyXk2mb4n7ltxmCu0WpUQEIwycCSxEpsaPK0oAilNXpn+B3liJGVIjhCtLMCKOKVTcKuc=
Received: from PH7PR12MB6812.namprd12.prod.outlook.com (2603:10b6:510:1b6::15)
 by SA3PR12MB7829.namprd12.prod.outlook.com (2603:10b6:806:316::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Sat, 5 Dec
 2026 00:36:08 +0000
Received: from PH7PR12MB6812.namprd12.prod.outlook.com
 ([fe80::a6a8:1bde:c3fb:1069]) by PH7PR12MB6812.namprd12.prod.outlook.com
 ([fe80::a6a8:1bde:c3fb:1069%6]) with mapi id 15.21.0688.009; Sat, 5 Dec 2026
 00:36:08 +0000
From: "Deucher, Alexander" <Alexander.Deucher@amd.com>
To: "Zhang, Yifan" <Yifan1.Zhang@amd.com>, "bhelgaas@google.com"
 <bhelgaas@google.com>
CC: "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>,
 "linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH] PCI: Avoid D3 in rumtime PM for AMD gfx v12 PCIe switch
 upstream port
Thread-Topic: [PATCH] PCI: Avoid D3 in rumtime PM for AMD gfx v12 PCIe switch
 upstream port
Thread-Index: AQHdgsw1NMVotNOZpUaQeEhxJWCKkLdNm3UA
Date: Sat, 5 Dec 2026 00:36:08 +0000
Message-ID: <PH7PR12MB68123E1A523F1B84F09E25EEF7492@PH7PR12MB6812.namprd12.prod.outlook.com>
References: <20261203021508.3231344-1-yifan1.zhang@amd.com>
In-Reply-To: <20261203021508.3231344-1-yifan1.zhang@amd.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Enabled=True;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_SetDate=2026-12-05T00:35:33.0000000Z;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Name=AMD Public
 v26; MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_ContentBits=3;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Method=Privileged
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH7PR12MB6812:EE_|SA3PR12MB7829:EE_
x-ms-office365-filtering-correlation-id: 9649767e-01cb-40c1-36ed-08df5267c128
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|11063799006|261009223027099003|18002099003|22082099003|56012099006|10067099003|261026121527099003|261022105027099003|261022075727099003|261026140227099003|261028144727099003|261021121427099003|261102123227099003|38070700021;
x-microsoft-antispam-message-info: bVjYBGh+uilbiRolF5qnTUb66wDf1H0AtMtHgxq26+PX4BILfrSivv1+4yZA8m+wWLcj24RYmw0DNqIzXSAVsCWOERbefbn+5iMC/vIt821e2bPwmrT3ZbPF6OUEmm7m8ssIG0abjcjlIgPIny/Ib5d1g1qxKlPN+khs+aqj+KAqhaHAKPgHye43OfmMAb1FLaIuZbXtLsDgcSDe/a0itMJ15+d1mCkboLFKTDZ5hUK0oZbWE1pqDqySGx94xsLrk1r0Ods4geRyqHIxooNP3TOkvsako/kbGqUdWDpcpf33pSyHCP89Ft9/vtFl2LcFdLrGnAamgCwy29g4V8gvwSlkAGErhLu+bc6m/7TAXDgKZNRrNKopv9X8xuqyS4FnE0An141pbmqr2r7XfsF7pAFDexQahDaz7Tyb05XX6/WpmgGgQAd9PP5W+4H/kfkwNKpR0xOUb1W+QUuG8BovhWnW5a9PqHrXW6wQvidmasrZaBo5l65vEgm9XAMtPWRNjjxnZuBnrCUaDQLYyTc5v7iUhE1S6nSVDFV3l/iKDiRCWA+TSZr3IijocSsz5SspyJFhbxm2o6UO6hiACrm8cmgmmYXvrFTe1Uqq9EU0fhCPltI0VN49jneGcM41zB4130wRjiWQ7heKfL56x1Zw7Z6Pz9fAtTR0QrrBj8LYkhGgGpqKlVvg7kz/ZEi1l+AShTctGs9wu0Xr/gyChm1k0iphQ/LuXGl+aVgyxjSY7Cg=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB6812.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261026121527099003)(261022105027099003)(261022075727099003)(261026140227099003)(261028144727099003)(261021121427099003)(261102123227099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?SLnd5JvgTwMfKLTq1zXNqG13khyRaarQg1S0Vk6M1DID6KxwSK3gLZpu3KIN?=
 =?us-ascii?Q?xiW6wfLuzqKAnTUkH/kn6dl/JKtWSHtWnMN+fwzD968zwQTaxt0icX6cHfLw?=
 =?us-ascii?Q?qcA+lETl5sfgneo0Fj8C2D3Jsrr+ibLoRMdXNYX/TAIEcKZEv2bQ6jS5UUwY?=
 =?us-ascii?Q?AjG3CJnK26FWgVLhC2nHsXcxye1ra1C3ifySrnW+L6eDqJ+GF+YNcNUYMwkx?=
 =?us-ascii?Q?OI1k5vnYFOdAggarS+kdunI66r5V4J6cixRV41nBeTmYLfxIBuXRCDB7156a?=
 =?us-ascii?Q?vXgMP8tPd6EIonWV1gJErt2DaGWdQDQ1ezTDHnXp4R3tFYZOaizEVjMw96Ps?=
 =?us-ascii?Q?HOgRM7SaiANl/UEIxrSWrr1BZih5zYDR3Im2eXXi9Md3aDPxQmEnDQ6Mx7EN?=
 =?us-ascii?Q?NMG3X1JTXLi2GjiW2+HVRiTPGYspQn5fIY0OAarTKY0Nh0swd900gn8l6c5l?=
 =?us-ascii?Q?uTVKVzpOaZBFrur3jZsSOLho2Hqkjl4VGSvr9C3eJ9HA0YtuhtS6K+158bNQ?=
 =?us-ascii?Q?98WaGEtYp7xUNwcHxN0WtPZouRK4EvI4d+cOuZkOGdY0IdDVM+0qzmMdT9fu?=
 =?us-ascii?Q?uN2DheN5wK9LMNvZtzPfhO3t+s+Du8ay1ekPnUSS0xLRJlcRKwVOt6H2XffA?=
 =?us-ascii?Q?XNOu9+qcMiXar+UON65jFRiCaq9Le9tOil4pVDsX9vwSjs2J3EVegqXvSD4k?=
 =?us-ascii?Q?Gmqt8575zlOMmS4foGCTJSnEwhziKIFGtzky3ZuJpwzDpDkp6uMMl0HjeNlA?=
 =?us-ascii?Q?rHsdWE9RapVJ+kqkZTOheAr+M1iiXDuNiLGU/JAhcz6/aymJmNzphzx2ubAX?=
 =?us-ascii?Q?Cdd7g9di5m34KpEEhFJhh9UT/U5XxVZhVwZFeE2N/tT5Kar5mLeXeblCz/x7?=
 =?us-ascii?Q?pla55GnqpLQESZM1Xf/mJDA2sw0tRfpuicARCan4dJ5GBdVuRy4mUV1AIvUl?=
 =?us-ascii?Q?H/DIDeRrLqIq8jPtgM1b6+i5/EmL1S/IjFhdTNM+tK+7AEp6ucag4/31kQcD?=
 =?us-ascii?Q?SyN3Z/+/3h6MUOJZvVQw6mx4dV98bgtoCYjaqBFPOsnqZbmiFvwM1Gl07e/R?=
 =?us-ascii?Q?UG0V/U4KOoKgk/yqRhRq9Pu+UBsemEMw51uHGBh3E3wIwjzmMX0t3+TACJPt?=
 =?us-ascii?Q?xulscgOwtst0OiWcV1CEOH2cRaoXKNHOyVojBaufKXWVIKJm4LpKYp3I3hFc?=
 =?us-ascii?Q?jY7lTGLN58ZgzFOWIEeIqfgXZ1sU6WYcoX+8Fq+jDLNQ7mOFYC/iguAZKe2n?=
 =?us-ascii?Q?ZEumttJjNIBM8uFnyn4u3SZGXlaMHo2Od9LTlPS4gchrDacVdwbWpcbeJ/4I?=
 =?us-ascii?Q?ElOf7bIyAzxxI4YHE03cSQammoIfuCB8k0df8DV0IRlO+ToBTC62gTwNxdeP?=
 =?us-ascii?Q?C5fHqa6U1Dd3ePGVTQTSPkj/UlYTfw6lQenAI3wbK2Xezan6V7IL0u37HvNY?=
 =?us-ascii?Q?Ift3jkqJ3Qv/HvRIkoUMyZ2k9khsMe7z5XbKtzIaibpQzUwnW76G0jgvYI53?=
 =?us-ascii?Q?nkQg4svGfgsKhLJHxZcHK1m9OAVDchGh0BJp5mjdn6uxOZ+utxEFnprhCJJR?=
 =?us-ascii?Q?cDTvjGipAdc19QsC0zc0j7pgMZTb6SIEyUa/ye3XsdGnGz/8e2edtOQs6ynv?=
 =?us-ascii?Q?Ipi7kveuZQHBmQGipHHCzHH1HGFhE6Ap7FUhgcYZbCSNhBwCRFCqghejuN39?=
 =?us-ascii?Q?2bzBRoSIRq8tlcg8YEz1j5rrqmI9r9J4y+g9Ly8qnMcsSRER?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB6812.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9649767e-01cb-40c1-36ed-08df5267c128
X-MS-Exchange-CrossTenant-originalarrivaltime: 05 Dec 2026 00:36:08.5226 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: fAETzj25e90DzS6gjpAWE+a8mI+Q/CttmPwrGbrZkmQPxDPzx9/bwrQFpZtLkRSSRifz9W0XDBdyESynDwZn1Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR12MB7829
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Public

> -----Original Message-----
> From: Zhang, Yifan <Yifan1.Zhang@amd.com>
> Sent: Wednesday, December 2, 2026 9:15 PM
> To: bhelgaas@google.com; Deucher, Alexander
> <Alexander.Deucher@amd.com>
> Cc: amd-gfx@lists.freedesktop.org; linux-pci@vger.kernel.org; linux-
> kernel@vger.kernel.org; Zhang, Yifan <Yifan1.Zhang@amd.com>
> Subject: [PATCH] PCI: Avoid D3 in rumtime PM for AMD gfx v12 PCIe switch
> upstream port
>
> Do not put the upstream link on gfx v12 cards to D3 at runtime due to har=
dware
> limitation. It can still runtime suspend, but then stays in D0.  System s=
uspend is
> not affected and still uses D3.
>
> Signed-off-by: Yifan Zhang <yifan1.zhang@amd.com>

Reviewed-by: Alex Deucher <alexander.deucher@amd.com>

> ---
>  drivers/pci/quirks.c | 50 ++++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 50 insertions(+)
>
> diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c index
> b09f27f7846f..5f87606bf7a2 100644
> --- a/drivers/pci/quirks.c
> +++ b/drivers/pci/quirks.c
> @@ -2085,6 +2085,56 @@ DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_AMD,
> 0x15e0, quirk_ryzen_xhci_d3hot);
> DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_AMD, 0x15e1,
> quirk_ryzen_xhci_d3hot);  DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_AMD,
> 0x1639, quirk_ryzen_xhci_d3hot);
>
> +/*
> + * Do not put the upstream link on gfx v12 cards to D3 at runtime due
> +to hardware
> + * limitation. It can still runtime suspend, but then stays in D0.
> +System
> + * suspend is not affected and still uses D3.
> + *
> + * The switch has the same device ID on all Navi cards, so the affected
> +ones
> + * are identified by the major and minor revision of the port, which
> +are the
> + * upper and lower nibble of the PCI Revision ID.
> + */
> +#define AMD_NAVI_SWUS_REV_MAJOR              GENMASK(7, 4)
> +#define AMD_NAVI_SWUS_REV_MINOR              GENMASK(3, 0)
> +
> +static bool amd_gfx12_swus_no_runtime_d3(struct pci_dev *pdev) {
> +     u8 major =3D FIELD_GET(AMD_NAVI_SWUS_REV_MAJOR, pdev-
> >revision);
> +     u8 minor =3D FIELD_GET(AMD_NAVI_SWUS_REV_MINOR, pdev-
> >revision);
> +
> +     /* gfx v12 sw.us revision id 2.4 - 2.5 */
> +     return major =3D=3D 2 && minor >=3D 4 && minor <=3D 5; }
> +
> +/* Only log that the quirk applies, the suspend fixup below handles the
> +flag */ static void quirk_amd_gfx12_swus_no_d3(struct pci_dev *pdev) {
> +     if (!amd_gfx12_swus_no_runtime_d3(pdev))
> +             return;
> +
> +     pci_info(pdev, "PCIe switch upstream port (rev %lu.%lu), disabling =
D3
> for runtime PM\n",
> +              FIELD_GET(AMD_NAVI_SWUS_REV_MAJOR, pdev->revision),
> +              FIELD_GET(AMD_NAVI_SWUS_REV_MINOR, pdev->revision)); }
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_ATI, 0x1478,
> +quirk_amd_gfx12_swus_no_d3);
> +
> +/*
> + * pci_fixup_suspend runs before the PCI core selects the power state,
> +for
> + * runtime suspend as well as for system suspend.  Keep the port out of
> +D3
> + * only for the former.
> + */
> +static void quirk_amd_gfx12_swus_suspend(struct pci_dev *pdev) {
> +     if (!amd_gfx12_swus_no_runtime_d3(pdev))
> +             return;
> +
> +     if (pm_suspend_in_progress())
> +             pdev->dev_flags &=3D ~PCI_DEV_FLAGS_NO_D3;
> +     else
> +             pdev->dev_flags |=3D PCI_DEV_FLAGS_NO_D3; }
> +DECLARE_PCI_FIXUP_SUSPEND(PCI_VENDOR_ID_ATI, 0x1478,
> +quirk_amd_gfx12_swus_suspend);
> +
>  #ifdef CONFIG_X86_IO_APIC
>  static int dmi_disable_ioapicreroute(const struct dmi_system_id *d)  {
> --
> 2.53.0

