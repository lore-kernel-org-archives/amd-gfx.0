Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98BE3606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 16:10:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=rXUU6pH6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 37BC510F459;
	Mon,  7 Dec 2026 16:10:07 +0000 (UTC)
Received: from BL0PR03CU003.outbound.protection.outlook.com
 (mail-eastusazon11012063.outbound.protection.outlook.com [52.101.53.63])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B37CC10F459
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 16:10:00 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fVUkhI0dRom31GYwf1TB6Ls+sAJ+OkjyJx4X0bNu65qKtZmnidyGrBYjqRIAk67dE0rEUInEPr5959CUMXsQlObPaeLIuC+RP7zazfA5Pb6thKaklkBaqbPFdMoJ9OcQ4+rg60uPF2BHw/DX+vWv7rO9OhhoUnH+Ut43bmW6RxUEoduBsmZFI+XCcLzIC5TPFjHy6t5RHhJXSzorC0Gdk/djLyWi6NHOUbalspRb00VasVwgCB418X4mM/WogpnK3AmxMvN3uXFw+bh5DWVcASBIN1O+lmdEupQIb2Y91Ckt588JEjNgdz/O5FF/uptcnjoMy3ijuubH9dkDp5KdDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/nN6AtlcDMk3C08DFEXOQeRKLa7VyaXd3VBBcPPzKeI=;
 b=ebSvNvcUQi93b3HLqQScZi/uBPcHV/KpVAQaeorW7TCbId//o3QZ7uVMbGzY133CnHZ78GCkT8Do969fNIceBagoxqj5KEtf2tgulvUNU4sIVE8WoSowSwokP749QdjlHpPMDDeD73mY9hkRU4uCE97D3VBljCO4sbABuCsOlUaRik8Bzc7sQPnyaTNGLWFGwOllwVSwYLjezSET1be3qwSIBP6SV7jz1L04XuSAbfbwgUFM0MWlZYtaCS4jcdThM9+VyirGS3Pb47ns0aqX7iRAzgH22Vz/W1/UTFQwLLuCQH2lwBHg+WWeiXIVvwn0uvoEJeyMh5vh0n4dTaW2Vw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/nN6AtlcDMk3C08DFEXOQeRKLa7VyaXd3VBBcPPzKeI=;
 b=rXUU6pH6LpqbUUuZ8WLIZTTGbS6Ot3Z+wCli4g4sYieLyeaGLO/eijASnoHSA+Ady2AqZ7e2IpYJ9JYIEYzbbMo+8wldeWuRBfP+yVH+AuvyhMCocdqCHO2c0SeVDZKhnP4apqKBMRuVpELvjbtMi8Vj+cNuprt5GH2ypXG7fj8=
Received: from PH7PR12MB6812.namprd12.prod.outlook.com (2603:10b6:510:1b6::15)
 by SJ0PR12MB6853.namprd12.prod.outlook.com (2603:10b6:a03:47b::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Mon, 7 Dec
 2026 16:09:54 +0000
Received: from PH7PR12MB6812.namprd12.prod.outlook.com
 ([fe80::a6a8:1bde:c3fb:1069]) by PH7PR12MB6812.namprd12.prod.outlook.com
 ([fe80::a6a8:1bde:c3fb:1069%6]) with mapi id 15.21.0688.009; Mon, 7 Dec 2026
 16:09:54 +0000
From: "Deucher, Alexander" <Alexander.Deucher@amd.com>
To: Bjorn Helgaas <helgaas@kernel.org>, "Zhang, Yifan" <Yifan1.Zhang@amd.com>
CC: "bhelgaas@google.com" <bhelgaas@google.com>,
 "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>,
 "linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH] PCI: Avoid D3 in rumtime PM for AMD gfx v12 PCIe switch
 upstream port
Thread-Topic: [PATCH] PCI: Avoid D3 in rumtime PM for AMD gfx v12 PCIe switch
 upstream port
Thread-Index: AQHdgsw1NMVotNOZpUaQeEhxJWCKkLdOtoSAgAMAn3A=
Date: Mon, 7 Dec 2026 16:09:54 +0000
Message-ID: <PH7PR12MB6812180844DC1004EE8BF293F7572@PH7PR12MB6812.namprd12.prod.outlook.com>
References: <20261203021508.3231344-1-yifan1.zhang@amd.com>
 <20261205172835.GA974792@bhelgaas>
In-Reply-To: <20261205172835.GA974792@bhelgaas>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Enabled=True;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_SetDate=2026-12-07T15:19:43.0000000Z;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Name=AMD Public
 v26; MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_ContentBits=3;
 MSIP_Label_2d0b1989-8fc8-4a69-bcac-d46889461ba5_Method=Privileged
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH7PR12MB6812:EE_|SJ0PR12MB6853:EE_
x-ms-office365-filtering-correlation-id: 1251420f-0ef0-4470-85e1-08df547c8807
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|376014|1800799024|23010399003|18002099003|22082099003|38070700021|56012099006|261102123227099003|261021121427099003|261022075727099003|261026140227099003|10067099003|261026121527099003|261022105027099003|261028144727099003|261009223027099003|4143699003|5023799004|11063799006|6133799003;
x-microsoft-antispam-message-info: X+mJuNncgDMhRh0zrikeqrirYB2dJwOBENO8Brl99LInSyO+ZLwrsPuRby/LWSr/pdn9/HXc+M26BXhX3OpGBy17hRm3yL4IZKMRegF/KL/6ChUusYCv/Csz5JIh17cyDJ512T7vivnuS1txJ5ETOFdccEdjSJdlLs2rHrICP9WjWHUkTUEjXCBn6l4J/LAbFY24JzZMgBAqt2DKc286ayH4bz8uLRwGCui9ESJ6ei9khkK8rLveMLPct/c9fyiSK0vYPyTo+Ple8VGSEfNOhgPTcxGVUEb0ADejSKOlGDgQSV3jMyO7VSCq61oSj723GAtgQY33oUK5XaeHKtR6tTyJQpP2vTx08aM9kbQAUcNJl6HewHTh1RPHgG2LqcijpH+bCWT4NeTi2O12+o2tXhMlrEQ9O9XIzcFy+PcHhBGZ36vrbTBrcwxYLyUPiEW5uEzACHcaCiTXbxdhSzVH0OCvsESx6x/rGZcdcWaSBVTCL5sMvoz4ydU1FsjcnCA70m8TesSpfFgKSsJlh/IuqoCCbE3I1aOgB0xUAp8zKK1YPiK5KjqxDLh85uEPT5Rjxidbx1okIfKq8zhMBEg8bZYOPxNid/X7nxJ9TYAGy+8FOz85/7Z0gzgmtx2r2MAC4x5ajs+bJG/YKPdZdLwOdO9l6gPm1UVqmg79XXTHWXuq72Uk6GYh39yScDQsXFCnONNf26b0nB6Ead/6KvT+/p6iGzs/KWP8E2bWrprUoU0=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH7PR12MB6812.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(18002099003)(22082099003)(38070700021)(56012099006)(261102123227099003)(261021121427099003)(261022075727099003)(261026140227099003)(10067099003)(261026121527099003)(261022105027099003)(261028144727099003)(261009223027099003)(4143699003)(5023799004)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?vw54GP/7mBQ2ODqRkycYeReWD0tUZdeg6htkJtPV2cXufhSQ4GMT3xfSkdLO?=
 =?us-ascii?Q?mxXV4VUnEAp8u98hMqwd9mCjrMwngBgVabiGKWSS7UhfDLxjZ2XIWp9VwAwp?=
 =?us-ascii?Q?/E+kcjjp8FEGkSvzPBxXUBLmKOGGu1pTStw3nTbzg+aFulPXvrc0Ol1z7JjT?=
 =?us-ascii?Q?5mVtuh2sEcdcwcbu6jw2vm9Q/gfFqNfiQN4g0tGtbYwRHm7gpGUTLZ/SuWY5?=
 =?us-ascii?Q?QT7mV86MDDn5MtvcNRsMi0o/07j3NvB17wo8RdJdnDdQcoqA6MiGrACjRAFw?=
 =?us-ascii?Q?dO11fTAeNiEqGoHa6MBfjF+iCFLXmWF6t6LT5aYTolgoS45ksruUuKA+ZZDv?=
 =?us-ascii?Q?QwadxEfKmGB3aQGrfgRcTh6/WX1MJbvuB3sa0WVZSUR50fSsY+o2j6+iPjzK?=
 =?us-ascii?Q?MJ6mb3gw1uwDPoQ4tpV/cV419jMr9OxZCsnoTTqRUyocJwIDjNyVjXKC1NsC?=
 =?us-ascii?Q?s7+fwfPvlJILju9nPZcQc44zizKn6xfN4IfDEYVIKhDzyDf86snRCcHgTL6R?=
 =?us-ascii?Q?weTZ+kb34dSVnaYZGiYrEhPMKt58OvlHqsYyhf9nxyaGrgTKtjIrr+C+5Ukm?=
 =?us-ascii?Q?UozeGI6RF+r4+AOCQUtuXQlsfWATRZp3fxCrog7MvV3vYeucYg76m3oU1lnb?=
 =?us-ascii?Q?5z4oC6C/15gVtjU/JIUX0IFmQNnu3Chn4XIYpZPF/TybwZLKs0bfX2DmG7Rv?=
 =?us-ascii?Q?rW2um4XP91O8dZZFF/dLZY7xOqF63whxnPRRhx9l+8LUIf6OHiJH3I9VDpQW?=
 =?us-ascii?Q?ttPhA8mtuDpdpeYe/qxUO8cIdvUX02ItXbdD28pdLEHLsD7HtZtK3vhR4IIQ?=
 =?us-ascii?Q?/TbWSYeAB/FiPh/l93Cehp16LwCSj2H1ohEe9LZqmB9f1VhEZyOlAdoEQYs+?=
 =?us-ascii?Q?S9FWd3IO4gtluIUQwggwn/ips5H3XrhYYjeXSjxG3Ej4lfVxx8yb8cekCQKr?=
 =?us-ascii?Q?uPlt13t0ljWqmyBxKkhFR40ifxrOnHOieIyU1wPQyKEYRm52BXnzd4KIM6yW?=
 =?us-ascii?Q?uArjwco/i9r3D//n7bynhZhswTLVFS775qos4DM+MGuKTo9GaOfsYMT6nEF8?=
 =?us-ascii?Q?ZirXhEAfUWcvHXJgpWXKAAoZAOafy+E46ak9eKVbnlhJjoOaYo+QmK0IPcX7?=
 =?us-ascii?Q?9zwSO2M2+U3dVud32QwzsAZ0kkJGFCVxJW3p5nj5dlE6Crxz0OTvV05gscXO?=
 =?us-ascii?Q?gdbGnSnWx7Ur8oLQsVApNajLcmRT3dx1egpweW1K4mGsBizoJyUy82maZRJQ?=
 =?us-ascii?Q?AgR2P0at5s6YSP6ZK6p79e58MyHib1zZTJuUaj8CBEdRsqlIrjNvE2fqHNFL?=
 =?us-ascii?Q?IC7EOscEvaUInOWkeyU4X4WulcksZEu7mGQq/M6Ng95Il6K4RjTDhlfSr3Zq?=
 =?us-ascii?Q?4uzvT5fy4Y7dCM4tEE8MW6NMLJ8fyPn7Uz2vXgFIh+Hc4lxKLRVLGGjTjXYT?=
 =?us-ascii?Q?1ahGgmGVOqgeNL5FYLBrGcJkMMUQWtkemTG6fyl9wi3QBEAfDKLX/5cUhObU?=
 =?us-ascii?Q?7G9+IeyeWoHrcZs0XzjvAokqhSnpjXc68G8q/qgNv9sUkXDhMsFPv+sYdTrZ?=
 =?us-ascii?Q?rqOALW8W3PLgAq5AJDbvYeDYqUE+95IgOeHzvb9mnZrdhQbguG9OjYTJG9Gh?=
 =?us-ascii?Q?2u5FI8WUwoxP/GdjsCj8aT/TDtZP9adikMs20eT0dxMd8qYJ0EvMoPxM3m/7?=
 =?us-ascii?Q?FBJzZrnHVA3AXVXScFPV6m+lGPBBDjuKHw3LIiXKlOyXS+01?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB6812.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1251420f-0ef0-4470-85e1-08df547c8807
X-MS-Exchange-CrossTenant-originalarrivaltime: 07 Dec 2026 16:09:54.4411 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: X+ocl1RLpOQ0/Jp3jOyETL4Z8QJDNQQuULUMKt5rxB64fVEFK22VduWspjfupo7qHthnowOSv2CRANH4v36yKg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB6853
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

> -----Original Message-----
> From: Bjorn Helgaas <helgaas@kernel.org>
> Sent: Saturday, December 5, 2026 12:29 PM
> To: Zhang, Yifan <Yifan1.Zhang@amd.com>
> Cc: bhelgaas@google.com; Deucher, Alexander
> <Alexander.Deucher@amd.com>; amd-gfx@lists.freedesktop.org; linux-
> pci@vger.kernel.org; linux-kernel@vger.kernel.org
> Subject: Re: [PATCH] PCI: Avoid D3 in rumtime PM for AMD gfx v12 PCIe swi=
tch
> upstream port
>
> On Thu, Dec 03, 2026 at 10:15:08AM +0800, Yifan Zhang wrote:
> > Do not put the upstream link on gfx v12 cards to D3 at runtime due to
> > hardware limitation. It can still runtime suspend, but then stays in
> > D0.  System suspend is not affected and still uses D3.
> >
> > Signed-off-by: Yifan Zhang <yifan1.zhang@amd.com>
> > ---
> >  drivers/pci/quirks.c | 50
> > ++++++++++++++++++++++++++++++++++++++++++++
> >  1 file changed, 50 insertions(+)
> >
> > diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c index
> > b09f27f7846f..5f87606bf7a2 100644
> > --- a/drivers/pci/quirks.c
> > +++ b/drivers/pci/quirks.c
> > @@ -2085,6 +2085,56 @@
> DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_AMD,
> > 0x15e0, quirk_ryzen_xhci_d3hot);
> > DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_AMD, 0x15e1,
> > quirk_ryzen_xhci_d3hot);
> DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_AMD,
> > 0x1639, quirk_ryzen_xhci_d3hot);
> >
> > +/*
> > + * Do not put the upstream link on gfx v12 cards to D3 at runtime due
> > +to hardware
> > + * limitation. It can still runtime suspend, but then stays in D0.
> > +System
> > + * suspend is not affected and still uses D3.
>
> D3 is a power management state of a device, not of a link.  I guess there=
's an
> integrated switch [1002:1478], and we can't put that device into D3?

Right.  The GPU SoC contains an upstream port (the actual port that connect=
s to the PCIe slot), a down stream port, a GPU endpoint and a possibly an a=
udio end point.  Everything down stream of the upstream port can be put int=
o D3 at runtime with no problems.  The upstream port however can be slow to=
 wake up so something like a PCI config space read of an endpoint downstrea=
m from the upstream port may end up causing a timeout that could result in =
an AER depending on the platform.

>
> Can we say anything more about the hardware limitation?  Is there some
> published erratum about it that we can reference?  What happens if we
> *do* put it in D3?

Just putting it into or taking it out of D3 shouldn't be a problem, it's on=
ly an issue if you try and access something downstream while it is in D3 (e=
.g., trying to read downstream PCI config space).

>
> I'm guessing "It can still runtime suspend, but then stays in D0"
> basically means runtime suspend won't do anything with this device, excep=
t
> maybe save the config state in pci_pm_runtime_suspend()?
>

The downstream endpoints can still runtime suspend, but we shouldn't put th=
e upstream port into runtime D3 or if we do, nothing downstream of it shoul=
d be accessed until we explicitly take it out of D3.  At least that's my un=
derstanding.

We discovered this issue while testing PCIe passthrough of these devices.  =
In between testing runs, vfio and the hypervisor kernel would put the ports=
 and endpoints into runtime D3.  If we used lspci to look at downstream end=
points while the upstream port was in runtime D3, we would see occasional A=
ERs.  We discussed this with the windows team as well and apparently window=
s doesn't put PCI ports or bridges into runtime D3.  They only put bridges =
and ports into D3 on system level transitions (e.g. S3, S4, etc.).

Alex


> Wrap this to fit in 80 columns like the rest of the file.
>
> Pick either one or two spaces after period and use it consistently (also =
in
> commit log).
>
> > + *
> > + * The switch has the same device ID on all Navi cards, so the
> > +affected ones
> > + * are identified by the major and minor revision of the port, which
> > +are the
> > + * upper and lower nibble of the PCI Revision ID.
> > + */
> > +#define AMD_NAVI_SWUS_REV_MAJOR            GENMASK(7, 4)
> > +#define AMD_NAVI_SWUS_REV_MINOR            GENMASK(3, 0)
> > +
> > +static bool amd_gfx12_swus_no_runtime_d3(struct pci_dev *pdev) {
> > +   u8 major =3D FIELD_GET(AMD_NAVI_SWUS_REV_MAJOR, pdev-
> >revision);
> > +   u8 minor =3D FIELD_GET(AMD_NAVI_SWUS_REV_MINOR, pdev-
> >revision);
> > +
> > +   /* gfx v12 sw.us revision id 2.4 - 2.5 */
> > +   return major =3D=3D 2 && minor >=3D 4 && minor <=3D 5; }
> > +
> > +/* Only log that the quirk applies, the suspend fixup below handles
> > +the flag */ static void quirk_amd_gfx12_swus_no_d3(struct pci_dev
> > +*pdev) {
> > +   if (!amd_gfx12_swus_no_runtime_d3(pdev))
> > +           return;
>
> I think it's needlessly confusing to negate a function called "no_runtime=
_d3".
>
> > +   pci_info(pdev, "PCIe switch upstream port (rev %lu.%lu), disabling =
D3
> for runtime PM\n",
> > +            FIELD_GET(AMD_NAVI_SWUS_REV_MAJOR, pdev->revision),
> > +            FIELD_GET(AMD_NAVI_SWUS_REV_MINOR, pdev->revision)); }
> > +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_ATI, 0x1478,
> > +quirk_amd_gfx12_swus_no_d3);
> > +
> > +/*
> > + * pci_fixup_suspend runs before the PCI core selects the power
> > +state, for
> > + * runtime suspend as well as for system suspend.  Keep the port out
> > +of D3
> > + * only for the former.
> > + */
> > +static void quirk_amd_gfx12_swus_suspend(struct pci_dev *pdev) {
> > +   if (!amd_gfx12_swus_no_runtime_d3(pdev))
> > +           return;
> > +
> > +   if (pm_suspend_in_progress())
> > +           pdev->dev_flags &=3D ~PCI_DEV_FLAGS_NO_D3;
> > +   else
> > +           pdev->dev_flags |=3D PCI_DEV_FLAGS_NO_D3; }
> > +DECLARE_PCI_FIXUP_SUSPEND(PCI_VENDOR_ID_ATI, 0x1478,
> > +quirk_amd_gfx12_swus_suspend);
> > +
> >  #ifdef CONFIG_X86_IO_APIC
> >  static int dmi_disable_ioapicreroute(const struct dmi_system_id *d)
> > {
> > --
> > 2.53.0
> >
