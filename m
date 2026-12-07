Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 669BC606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 07:52:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=SUD+vp3U
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0632B10F027;
	Mon,  7 Dec 2026 07:52:13 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010020.outbound.protection.outlook.com [52.101.61.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E128010F040
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 07:52:06 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=x1NW/Vvjzmk2oR/aNHUJybizlBYkfFjbnb1ChfDWktnMAXcYp1S0F8ARTSsKbx4Lvu33ySGvDaLIeK6D4L8uSbQQAd7hHJFzdByiq2lWxTUy+3FXRoghM2eS0Z2ojxNT2EjIjnccrd7yGNGkmzoUmRzRBcHmrjsR0FgOFp6Py4EQKdHVTlBOKLgPvu/SY1fWUen55dYuM6pbyqOM8AiSHDSPuA8JdDmT0JOqrp8tr2Or2Rdo+qfei+l2Tb7my23MJpd2pCOM1D/9/F0GN3u0fcZuwqmFhSM1vKF13G8n402xhp+setnJ8krzVlLs9gviMLfzeAmNuovr9IWdIIxTKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GZQ0LsoQF3mmygbF5WiNx88GkudK2zrJcU2SnIXVxNI=;
 b=vIRuIERyjvfjiAj/ETwrjd1bbzkZU9npXHOWTVsj0azRnb4WmT+FXbDCKKqNwSuwDkXZQo9qNGofJL7m8RqvghxYUSakPbFutAKkRHJp7dWomHfLWpxvfAkJzjhNVOh6gYGdylGb6Kgd3LXWb+dmPJY/4WrKbsOaPkUPGfHMab2aQkp/ZBUGuomgU5oMFaG5yaUdlFFo6R3Ex/IjXL/BREIeBYqa/+8S4E4tjjkeQTiBqZgyRm4XSdXly+pOx22BBe7M1ALrXSSJoTgsxUE7vwOZ2iOzLG9hTIzU+9vdJhSr7443ihjoURuvUcLrLeUuwRhZvW7YOjBT3oQ7t9XTEg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=GZQ0LsoQF3mmygbF5WiNx88GkudK2zrJcU2SnIXVxNI=;
 b=SUD+vp3U+bdToP1WzDH9f68/79LO59LbLTNgm+sUGFyoCX5xncc51QTuQ76+80gDuFBR25K/w55U/Roh1fBuXcTIjzVc9ieNg4BpzGTbvkKKnm85kamQxE4oGwqWMW6ZRYh8NMjnOqL1YLxsfw8pOBRk/lGHYkjldRYRajT/KZU=
Received: from DM4PR12MB6374.namprd12.prod.outlook.com (2603:10b6:8:a3::18) by
 IA0PR12MB8715.namprd12.prod.outlook.com (2603:10b6:208:487::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 07:52:02 +0000
Received: from DM4PR12MB6374.namprd12.prod.outlook.com
 ([fe80::af35:a7a6:6ca:7fcf]) by DM4PR12MB6374.namprd12.prod.outlook.com
 ([fe80::af35:a7a6:6ca:7fcf%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 07:52:02 +0000
From: "Zhang, Yifan" <Yifan1.Zhang@amd.com>
To: Bjorn Helgaas <helgaas@kernel.org>
CC: "bhelgaas@google.com" <bhelgaas@google.com>, "Deucher, Alexander"
 <Alexander.Deucher@amd.com>, "amd-gfx@lists.freedesktop.org"
 <amd-gfx@lists.freedesktop.org>, "linux-pci@vger.kernel.org"
 <linux-pci@vger.kernel.org>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH] PCI: Avoid D3 in rumtime PM for AMD gfx v12 PCIe switch
 upstream port
Thread-Topic: [PATCH] PCI: Avoid D3 in rumtime PM for AMD gfx v12 PCIe switch
 upstream port
Thread-Index: AQHdgsw1dJA3fkNYgUqQ2froC662s7dOtoSAgAJ4cSA=
Date: Mon, 7 Dec 2026 07:52:02 +0000
Message-ID: <DM4PR12MB63742E269F1DB9F37F5D0E2FC1572@DM4PR12MB6374.namprd12.prod.outlook.com>
References: <20261203021508.3231344-1-yifan1.zhang@amd.com>
 <20261205172835.GA974792@bhelgaas>
In-Reply-To: <20261205172835.GA974792@bhelgaas>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Enabled=True;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_SetDate=2026-12-07T07:12:16.0000000Z;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Name=AMD Public
 v26; MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_ContentBits=3;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Method=Privileged
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM4PR12MB6374:EE_|IA0PR12MB8715:EE_
x-ms-office365-filtering-correlation-id: 14e7336d-5c50-4668-6eb9-08df5436fb02
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|38070700021|56012099006|261021121427099003|261022075727099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|261028144727099003|261102123227099003|11063799006|4143699003;
x-microsoft-antispam-message-info: XprVHE4kdy5AnIfQ7QBf37dv5qnMGorE03LVhQGIG3gfYvVR4zbIclpsHjybEv/WUx+Ufrqwn/3exOjwARVqFJjbW+dR/LNpOQhOFgOtcHhjMGjIsTsEomNaInG2mlqkItW0J0xBjVcgNiMNbqzEzRYGhq/OPBpnFZAFuFLGF38vJTi/cJmq55qWZ95ldeALaoFAcMMAQFJrNutdTxFGCZ7fpzuiapvcf8SONikNNjY3yftdmypcM27y2HNQX0ZhG71Swl9Mg0jrbOkdOW6IsCv3/C+re6bSb9MR+xtwlEqml9Sk0LNWRHwkSKL4z4k1yzzSG0feq4lIu5Kqk81vTQiFeDIUix/9RTsW8xm6nxyaXq7MG8RMtDOr/SmjBFzJd9o3nnW8+Pps61qL3yN1it+hZkfjp3toqaPw3faeQrdZurT5o/OI7uz5bEBOJCBilsaNpd1+ZUnGqHeQ4Xs72zE36PAdFvzeZRwjxxYu1aDW4la0awXYgR9PaFWRKSybJOv0pYjjy4KiMoMdGnYeWoMVsVz+MIsXOTUeZdfAufmlN+w8CA/xUPZJx9/V8DJi7ZerS4w7Tsmo1rPK2omKiYNE9HhXkC/SRrICORUAo4Ko25Ufmci/FkFhe92OSl0Dk+iktg9KfyNFM6RTzeD8ETAJgWfKNhndcxy0cyRthPfRBwBU04f1pzKuUdc187LzC99EDsbV8Nj3XbJtxYB66Krj4VXRN1CAxcKmYetOiUw=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR12MB6374.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(38070700021)(56012099006)(261021121427099003)(261022075727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(261028144727099003)(261102123227099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?eSNi+emJcOmyYwVBuavwhdi2+z9JHT0t9J7B2pVuq/BnESqO0he1RXIo6OHd?=
 =?us-ascii?Q?nrmmMMmEHjXGivho3WeXUxDhjrcPRnSUEzXJrlAMunGNzbeeWRkZahGD1lbv?=
 =?us-ascii?Q?EI96+Bjo+VPQ5EnOv2WC9Z87K+FcxAtiJk3Pk+f1iQgG46uhdV9b03aGFA8P?=
 =?us-ascii?Q?+2y/gK2PSDL8OVq9/uyJgJzpZ6PdSHh59dWRVGSOBUx/U9+ElsOW5cfJHklY?=
 =?us-ascii?Q?hOUPRoeM9aMEIqGM8wDRnZ/0jts1LZS3wZxRNSnLKac6IrMXPg9FexWuUIio?=
 =?us-ascii?Q?r7MeyblAlhic0bKbQVwooZIgTS3QYXYuqp/qUuOml4XZ7Lsq8TTpt28N6Uwz?=
 =?us-ascii?Q?12LaaMxKWMF+3QoSDBx4LpxwJp68kCAeVggLWQv+L3tnfoFKDioYdL50X0UL?=
 =?us-ascii?Q?w+fcSn5rWyrS0oxxGoCOu5dUZL930jMM6k9LhHR4oddMHgXNl0VUkdJEmxQO?=
 =?us-ascii?Q?rIJiXkairPAjfC+s8JanXh2rW93sjmAPbB/T8CT6Di2kKyTUo74gmw0vyBGz?=
 =?us-ascii?Q?cS6A+lygCiLQS7bCwtshgdyKhxDm7AdUo1bTj5/X+Ob90iZrT5OF+mVCYidi?=
 =?us-ascii?Q?bBWydJHGPuv62kPgM8mgsWwhNJe7A9DipD6E/EuI+5nUPL+bzu71jaN4/6EQ?=
 =?us-ascii?Q?4mEkEX5epr+v1+HtYFilHXcLerSG7L9pQJIb62e3H95NwDKuZzxxZdy7hC1l?=
 =?us-ascii?Q?k086HlKeJEJBpGN0MIdH4CDqxFF+ZcOg8SZn1WCYBBFd+9HouQ9rIfbn0x+X?=
 =?us-ascii?Q?WjLGPOazjBqRrguWFS0w2W8gibIwvZ6YA7U6XS4kAXcxsAKMFFTFxmHEXUQO?=
 =?us-ascii?Q?4YLbMoPN98XUQuFyG3u3xdJCaB31idpFmAjTRXXmY4gyF3pKq4tAg3nJG/4y?=
 =?us-ascii?Q?La4Yfx3x9e700GmeFvS5f92jzrzk15D5V8yqXDDF5syaOmoHi/Mwn9YkDzKs?=
 =?us-ascii?Q?YZq8Aeqit4EVaHPRouOJQ83C6NNBK1t2vdf1aPC8kSTVgiH2E96TXiK8MvoE?=
 =?us-ascii?Q?NpfP/CHYjAxqTZs2fRzMEdATN3vIItsl9f8c5YCg5CYbKQ9HY7HSJlnIdHuv?=
 =?us-ascii?Q?g0A9unJfLmI5dNM9EPB5bBD1QBUyxQw5CguoUBEMW2c3ndnsQ0aIAH+OLfbA?=
 =?us-ascii?Q?Jh/NiDBItDfXkzuAaTsUwAF2Y2eAFo2ZBt/ltjBXkmfZL0S9uiIugrplbfKf?=
 =?us-ascii?Q?PoaWdYsJZzdersIS63dhqMfOzFNhtIFTErvPc5VAKQCG4+52Qtq98JLSs1d5?=
 =?us-ascii?Q?v6rkHtPWKqsyHM/UFTLIoUUUUdv15HVrT0MiM0N2jCWv2JzjiCn08e3yRsUd?=
 =?us-ascii?Q?EthCGKbYP3lDwULSGwbD74o5JmObAY+bSMlh3VbTlX6WuawwUlYbqgps1np9?=
 =?us-ascii?Q?s6t293fKsDOUkFgKqCzFbz32HAjPuWaXkHHnGIX9h8wWpdt9JW2NqTGIQUIC?=
 =?us-ascii?Q?sAqfbUviRcoxgX7siDAycWahJLTzgDhnVbB9WYc5X+vU8+Tnvf1zNiWSoN9Q?=
 =?us-ascii?Q?cU/B/0ByZrVmcEvgwYcGjH5lSbcj3Aukz65hjsG/l4ZDNt1+AyZWhVHeQzei?=
 =?us-ascii?Q?nX1KQ3He8E0aC0f5ZxSwca4cP151BUwUUsZwfojEvuweQOV7feT2mit0OnEB?=
 =?us-ascii?Q?GG1311U2ArqgDJ8IZfCWhHPwar0svIbHjoYZFVG1rIM2cDWUY8twHkvHgIkl?=
 =?us-ascii?Q?wz+7n2TzpoUl9O4ftyrq8iOIagMkhtMN28wSFhETeVnplvzb?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB6374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 14e7336d-5c50-4668-6eb9-08df5436fb02
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 07:52:02.5518 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: YBYREeq5BsuvoG02JYjfWBGJh5hPMmTSaZPf4yqmbYmJ5QHBWuug2SGe55vcUOGE
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB8715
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
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Public

Hi Bjorn,

Thanks for the review. I will address your comments in v2. There is no
published erratum for this yet.

Best Regards,
Yifan

-----Original Message-----
From: Bjorn Helgaas <helgaas@kernel.org>
Sent: Sunday, December 6, 2026 1:29 AM
To: Zhang, Yifan <Yifan1.Zhang@amd.com>
Cc: bhelgaas@google.com; Deucher, Alexander <Alexander.Deucher@amd.com>; am=
d-gfx@lists.freedesktop.org; linux-pci@vger.kernel.org; linux-kernel@vger.k=
ernel.org
Subject: Re: [PATCH] PCI: Avoid D3 in rumtime PM for AMD gfx v12 PCIe switc=
h upstream port

On Thu, Dec 03, 2026 at 10:15:08AM +0800, Yifan Zhang wrote:
> Do not put the upstream link on gfx v12 cards to D3 at runtime due to
> hardware limitation. It can still runtime suspend, but then stays in
> D0.  System suspend is not affected and still uses D3.
>
> Signed-off-by: Yifan Zhang <yifan1.zhang@amd.com>
> ---
>  drivers/pci/quirks.c | 50
> ++++++++++++++++++++++++++++++++++++++++++++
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

D3 is a power management state of a device, not of a link.  I guess there's=
 an integrated switch [1002:1478], and we can't put that device into D3?

Can we say anything more about the hardware limitation?  Is there some publ=
ished erratum about it that we can reference?  What happens if we
*do* put it in D3?

I'm guessing "It can still runtime suspend, but then stays in D0"
basically means runtime suspend won't do anything with this device, except =
maybe save the config state in pci_pm_runtime_suspend()?

Wrap this to fit in 80 columns like the rest of the file.

Pick either one or two spaces after period and use it consistently (also in=
 commit log).

> + *
> + * The switch has the same device ID on all Navi cards, so the
> +affected ones
> + * are identified by the major and minor revision of the port, which
> +are the
> + * upper and lower nibble of the PCI Revision ID.
> + */
> +#define AMD_NAVI_SWUS_REV_MAJOR              GENMASK(7, 4)
> +#define AMD_NAVI_SWUS_REV_MINOR              GENMASK(3, 0)
> +
> +static bool amd_gfx12_swus_no_runtime_d3(struct pci_dev *pdev) {
> +     u8 major =3D FIELD_GET(AMD_NAVI_SWUS_REV_MAJOR, pdev->revision);
> +     u8 minor =3D FIELD_GET(AMD_NAVI_SWUS_REV_MINOR, pdev->revision);
> +
> +     /* gfx v12 sw.us revision id 2.4 - 2.5 */
> +     return major =3D=3D 2 && minor >=3D 4 && minor <=3D 5; }
> +
> +/* Only log that the quirk applies, the suspend fixup below handles
> +the flag */ static void quirk_amd_gfx12_swus_no_d3(struct pci_dev
> +*pdev) {
> +     if (!amd_gfx12_swus_no_runtime_d3(pdev))
> +             return;

I think it's needlessly confusing to negate a function called "no_runtime_d=
3".

> +     pci_info(pdev, "PCIe switch upstream port (rev %lu.%lu), disabling =
D3 for runtime PM\n",
> +              FIELD_GET(AMD_NAVI_SWUS_REV_MAJOR, pdev->revision),
> +              FIELD_GET(AMD_NAVI_SWUS_REV_MINOR, pdev->revision)); }
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_ATI, 0x1478,
> +quirk_amd_gfx12_swus_no_d3);
> +
> +/*
> + * pci_fixup_suspend runs before the PCI core selects the power
> +state, for
> + * runtime suspend as well as for system suspend.  Keep the port out
> +of D3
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
>  static int dmi_disable_ioapicreroute(const struct dmi_system_id *d)
> {
> --
> 2.53.0
>
