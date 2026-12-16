Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E8A7606A31D
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 14:16:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Z/usellS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B186A10E0FF;
	Wed, 16 Dec 2026 14:16:02 +0000 (UTC)
Received: from DM1PR04CU001.outbound.protection.outlook.com
 (mail-centralusazon11010040.outbound.protection.outlook.com [52.101.61.40])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 383BB10E0FF
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 14:15:57 +0000 (UTC)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GLpCUr4AA8/vmRGDZQUB02DEdjR3HY0+osvGtyipDsMoE9/mzT9473GahHaueyxqFk8WinepI0Qp/y2rpqv54RYMRYdn09urHa93lmxXjnbssJc+yKYjqCnUsSDlUf3T/Rzb8LjopISfQEjR3Vopt+y5KNCa406KAYUMSBHR8+jGpkmWdJJwkisUj5vPoBeSdIu+yuxZFmZH9SbwMZhEdff2Z7d+xiUEQqrY9lea7mIPP/6wazA51PJJB/tQG9R9MBtD4ggBSB4RtSqM1+lm2A0EO3FoetDFaJTR0unhbR3xh0s5+2yDf6hVH1wUywwySba5HhBB8wBlB0JRh6stPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/pSb3XvDQom0rHy2n6neGUABYEgLLZqMybp68yEPc1E=;
 b=pzftB98S7uj6+ls/g9omAIZ5eX87q+5e9ym6+AsLmXSi+SlA63oCKNP8/T770F6/uaAAVwpzuPE6v/QOxw3BTLJ+/e6CWuMflUcRSBc+iZLu6dSXmSnhta+/+itWAD27kDQCECTnzbiYjuJraJa51AEp+WG2SFKJodvB/SIoUZnSVxJC0NmB+tPMnwE2xY85yeg/aVYLjQyQyiwwUPViMl+W2Cjt3Z2dDXuZqh7AnpNeA9iK+kktC0C5ceakh5XyEwElYlC7zk6ahaIY0osl/PlwbdrcWlGYSWWnoQi0HuK6s9vOWAbQXM6AVTKcSIl6BQtLMoCrxkactOzbDEeacA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1; 
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/pSb3XvDQom0rHy2n6neGUABYEgLLZqMybp68yEPc1E=;
 b=Z/usellSowVYf4AOJy6Gp5B/1WVg1QtAoeZRZ0erfzsI9HG9co9e9WIGTUwrbQT9AVWq13x3/05Q+s5nI4gyKvfqXUjk42fTTMT0C5Djdl6TOohauPgm73RGx5ePIuSGIcNM4S8ExMMZWKMYxVaURgcZFd4i6aTorwsrOiubBhc=
Received: from IA1PR12MB6356.namprd12.prod.outlook.com (2603:10b6:208:3e0::5)
 by SA1PR12MB7271.namprd12.prod.outlook.com (2603:10b6:806:2b8::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 16 Dec
 2026 14:15:51 +0000
Received: from IA1PR12MB6356.namprd12.prod.outlook.com
 ([fe80::ff6d:9e44:521d:dda3]) by IA1PR12MB6356.namprd12.prod.outlook.com
 ([fe80::ff6d:9e44:521d:dda3%5]) with mapi id 15.21.0688.013; Wed, 16 Dec 2026
 14:15:51 +0000
From: "Zhang, Yifan" <Yifan1.Zhang@amd.com>
To: Bjorn Helgaas <helgaas@kernel.org>
CC: "bhelgaas@google.com" <bhelgaas@google.com>, "Deucher, Alexander"
 <Alexander.Deucher@amd.com>, "amd-gfx@lists.freedesktop.org"
 <amd-gfx@lists.freedesktop.org>, "linux-pci@vger.kernel.org"
 <linux-pci@vger.kernel.org>, "linux-kernel@vger.kernel.org"
 <linux-kernel@vger.kernel.org>
Subject: RE: [PATCH v2] PCI: Avoid D3 in runtime PM for AMD gfx v12 PCIe
 switch upstream port
Thread-Topic: [PATCH v2] PCI: Avoid D3 in runtime PM for AMD gfx v12 PCIe
 switch upstream port
Thread-Index: AQHdhiUH3HPcPohr3U6qHZGnO1BNebdevPKAgAAYqoCAAOvsMA==
Date: Wed, 16 Dec 2026 14:15:50 +0000
Message-ID: <IA1PR12MB6356A5C239050B04EDF193ACC15E2@IA1PR12MB6356.namprd12.prod.outlook.com>
References: <20261215223543.GA2618647@bhelgaas>
 <20261216000359.GA2630299@bhelgaas>
In-Reply-To: <20261216000359.GA2630299@bhelgaas>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
msip_labels: MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Enabled=True;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SiteId=3dd8961f-e488-4e60-8e11-a82d994e183d;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_SetDate=2026-12-16T14:08:23.0000000Z;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Name=AMD General
 v26; MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_ContentBits=3;
 MSIP_Label_198e8dea-a4f3-4850-b16a-fd6d2b1302b4_Method=Standard
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: IA1PR12MB6356:EE_|SA1PR12MB7271:EE_
x-ms-office365-filtering-correlation-id: d9652a53-d92b-4c06-93d4-08df5b7f168f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|18002099003|38070700021|22082099003|10067099003|261028144727099003|261022105027099003|261009223027099003|261022075727099003|261026121527099003|261026140227099003|261021121427099003|261102123227099003|11063799006|56012099006|4143699003;
x-microsoft-antispam-message-info: A8KV9c+PgEKVrZAfdubSxGpnJWha1rV2rhYpXc0IgsbWlhdNJcRyc7gwmIS1QMZlypdtwDGSAADxzBvc6XJIyWl5VkeaRy3ed8imI1ZChcUdIjrVXxi6fhkFSEzpBMjPnaa4NUZZll7SuBW+l0SMOCP/9oJIdBtDpXK9eH35AFCIqyFq9FJKlqBH9qJkKxAw99W2fr1mepznaYXnD6pCwpSup/qrxzHnk3btrL/8nW3yCMhg+qlwRY+HQ91OqXrmMxJsVOfEjuw6MElNIw5GzE1dNh715iexZ7ain2HDd5YV/QKF3G4QFbY6h8+pYoJvxR6+ERVzbcCnhPCai6bYagKSX2zQ/t1Tjangiuo/QDcHoIkrg/PMIy5Yu+ELXz6AKuQauQqVayPz0PYSgHHu7xSeEJd0VCTwDw3cUHKccyUwi3KDadPWoOxxSJDqTZCiGxYQjsGj+8a9uf5THO2XijeP+Z/0+JF6B7lS/ps0VNjbubZt1jYf5gUcsz82OavxZ1c5WdI8/B4i2TDVLPNjV/H+NUHPNoht3WIEhf1huW1JjXGTGwLaO2+P1vDA6VvWIGaJQ9kz1R3khSx4ad7TWEr09Nz+dNPRd80E84Im3edm4ixz0AST5QPSQ7mGtBeiO5I8sPZ4OlZeFgQ5VV5OdcA9E/OHsT942BBpfGFGHRiYoU/QMDnqlU2lZv47ejvDAR7ny5OIZNYlYEJBbVNATq8tsMc79MEYwXsjft0LoP0=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA1PR12MB6356.namprd12.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(18002099003)(38070700021)(22082099003)(10067099003)(261028144727099003)(261022105027099003)(261009223027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261102123227099003)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?P3D7oTHQhqi8bDwpjxjV6cPm+QaTTYDVxrbl3ZIZDsPzOx/BDZsDNBGbjXHa?=
 =?us-ascii?Q?98QsLFystcTrXMSgKum2a7AEtUp6usU0aj4esOJxECErl4L/SQNwWlOSyCc+?=
 =?us-ascii?Q?0djiU1rJJ+0Aki9JlG2puOY8P2WAzj75Hm2+sgnc7b5k4FiNYKLg/5AQ3Npl?=
 =?us-ascii?Q?FNbTFc4AJUFUAX+iVc5ZKtvRoGNITIQLu2x6Rj5iY7jE+OAasYQOpVfEqMzi?=
 =?us-ascii?Q?y3QRVnVgZeI9aDBMNdIbV+1NBw1kSguoDr9SaQIxc7w7e5YsyWrdJVd142Jg?=
 =?us-ascii?Q?Kg8430aZxJ7ojIlI1rQM6nCUmkZ147l+VRvCGnXxQwWzUPi+Hr98nVTjOSzq?=
 =?us-ascii?Q?BPIH8LKmCBG3lort/C3mB8nOFsPG39QSUCpdgno2/5C7KwjuzyxvMcoC2Xjy?=
 =?us-ascii?Q?XLNTOal4yC1iKfNxtitQ/WhaQ/2Cec0EQ1xeVLwu4UXh3tlycBAkujBfKP8m?=
 =?us-ascii?Q?Fir8EMaJU7dmE7BMFXYhr1qY+z/wF9q2XEgVRDSsKmI53zqF7AZRI+q4XfYg?=
 =?us-ascii?Q?gJ5p7JFPoJolIIqD7NrGkVo1yQnv0N4D0a/mARY1+wmOWVSFClOAB/bjX+Jr?=
 =?us-ascii?Q?1lKqk6rtOHuXvlaB5RMmWAeOL9zc2aDTfmvkJ8WaqtSbTSA8/neI0B7bS/Oc?=
 =?us-ascii?Q?IsXz55zLUr1YF+KPeNxLo0k6prMv2b1lVtIxpwRKQq6WZmyztYkC8z+wMBNS?=
 =?us-ascii?Q?lO2oUPVkGpCUS3KaIwJr9QWDi/ZQZDv4BcTLzg9+5MJMjyNUmuio7AThiN+X?=
 =?us-ascii?Q?/3shjgoIV6xkauqGnYakM/vMuMBuC4ZCaff9amQbFEQWNcRZY2qFFlESOhJG?=
 =?us-ascii?Q?DWpOj93Bq3xr2sy5FbbOEu51UdGDFZ2AOYXsRZja6rMrLmVAhZBaacYeuHZJ?=
 =?us-ascii?Q?GDXHBIe2hbemgmY8G6uudyX6PEdwp8sFL2aJVXDgbxvQcQ56g8+PaBD2soKl?=
 =?us-ascii?Q?ahTLAiqkIF28bApHZ9OPW3ayVRpzA6/q81SqkiFJovKevuFrqOWIrFzGhJLY?=
 =?us-ascii?Q?7VWqt9KKTBYt/f1LovhBq6m4m3ilK2A2N0gRk913c/KGCxCgxxwaZduMm8bb?=
 =?us-ascii?Q?AzankjJSubhWnjrqUd7qlay7VjxNGtDHx3SP1hLOoROFX2hBzp2qE7KHM712?=
 =?us-ascii?Q?Xu88isC+zX+QDfNd7JeMdlr/YuMb4uYuZ/Z6AsverxEJdy0x6FE2FVRQyk11?=
 =?us-ascii?Q?bYdwnSAMQe4jsVKtaIyLj6Sfgp8xjl0uFeVlYuTR6iW+40xkJXtFzyt9iSe5?=
 =?us-ascii?Q?5dTsQSKwJSQKbsC44mLIUttjcoCD7/Q40bEQh3ejRYyxpCKYoPbfbyMHukVI?=
 =?us-ascii?Q?MImlV14xPzk7ne1ouyLMPPEOyxO1yMkdtsEkuW7Nm1VZuz+eRN0h+00ONOl5?=
 =?us-ascii?Q?xIrMlaGYl+ZxkzBSnISj5o/4lqrY+eb8OvHBjrX2JLMUpdKvkZxKkAsBNm68?=
 =?us-ascii?Q?EnIf6b5Ei5og8vk7dG5N+VdwVeZhFFkkXcYLsFHAldQsw3PRd571Vnx0MvEz?=
 =?us-ascii?Q?Wuk3yC1ujpv/ZzDtF5iSJQjEm/FUU3nHfT+2IfQ0ftk6kDh12+I0uuEuVEMJ?=
 =?us-ascii?Q?sWSwaG53qYJkCmrgAZSQn2NM9fik09M17zDeaYMkkYispyRIQPKvaZq/9olI?=
 =?us-ascii?Q?NnIn6frveMvKw7t4rGCUKnOW3stPLZki9k/GxTSTnxx+/D7kq+Ct0gCbo4Wn?=
 =?us-ascii?Q?GUQ0O35P6c9W3qaaBIBcsELEWxnf+LipjT2u5IEfcnPbDbb1?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: IA1PR12MB6356.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d9652a53-d92b-4c06-93d4-08df5b7f168f
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 14:15:50.6828 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: pYeCQe7PZhh1OusRewPlV2b1Py/w7PJZmm4W+gbqe1M8SSiT7yr0zkg+YT1eTBCE
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB7271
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AMD General

In rare cases, this issue can cause the system to hang, but in most cases, =
it only results in a PCI AER error message in the kernel log. Given the pot=
ential for a system hang, I think this patch is a good candidate for the st=
able tag. Neither an erratum nor a user report has been made public yet. AF=
AIK, there is no specification for L1 exit latency.
.
-----Original Message-----
From: Bjorn Helgaas <helgaas@kernel.org>
Sent: Wednesday, December 16, 2026 8:04 AM
To: Zhang, Yifan <Yifan1.Zhang@amd.com>
Cc: bhelgaas@google.com; Deucher, Alexander <Alexander.Deucher@amd.com>; am=
d-gfx@lists.freedesktop.org; linux-pci@vger.kernel.org; linux-kernel@vger.k=
ernel.org
Subject: Re: [PATCH v2] PCI: Avoid D3 in runtime PM for AMD gfx v12 PCIe sw=
itch upstream port

On Tue, Dec 15, 2026 at 04:35:43PM -0600, Bjorn Helgaas wrote:
> On Mon, Dec 07, 2026 at 04:28:44PM +0800, Yifan Zhang wrote:
> > The PHY of the PCIe switch on AMD gfx v12 graphics cards cannot lock
> > fast enough when the link above the switch upstream port [1002:1478]
> > exits L1.  The link enters L1 whenever that port is in D3hot and
> > exits it for any traffic, so putting the port into D3hot can hang the s=
ystem.
> >
> > Do not put the port into D3 at runtime.  It can still runtime suspend:
> > the PCI core then saves its config space and sets up wakeup as
> > usual, but leaves it in D0. System suspend is not affected due to
> > different power sequence and still uses D3.
> >
> > Signed-off-by: Yifan Zhang <yifan1.zhang@amd.com>
> > Reviewed-by: Alex Deucher <alexander.deucher@amd.com>
>
> Applied to pci/pm for v7.5, thanks!

If this can hang the system, it sounds like this might be a candidate for a=
 stable tag?  Are there user reports of this we can reference?
Any public erratum for this?

What is the spec requirement for the time to exit L1?

> > ---
> >  drivers/pci/quirks.c | 57
> > ++++++++++++++++++++++++++++++++++++++++++++
> >  1 file changed, 57 insertions(+)
> >
> > diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c index
> > b09f27f7846f..b83f8c077544 100644
> > --- a/drivers/pci/quirks.c
> > +++ b/drivers/pci/quirks.c
> > @@ -2085,6 +2085,63 @@ DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_AMD,
> > 0x15e0, quirk_ryzen_xhci_d3hot);
> > DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_AMD, 0x15e1,
> > quirk_ryzen_xhci_d3hot);  DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_AMD,
> > 0x1639, quirk_ryzen_xhci_d3hot);
> >
> > +/*
> > + * The PHY of the PCIe switch on AMD gfx v12 graphics cards cannot
> > +lock fast
> > + * enough when the link above the switch upstream port [1002:1478] exi=
ts L1.
> > + * The link enters L1 whenever that port is in D3hot and exits it
> > +for any
> > + * traffic, so putting the port into D3hot can hang the system.
> > + *
> > + * Do not put the port into D3 at runtime.  It can still runtime
> > +suspend: the
> > + * PCI core then saves its config space and sets up wakeup as
> > +usual, but
> > + * leaves it in D0.  System suspend is not affected and still uses D3.
> > + *
> > + * The switch has the same device ID on all Navi cards, so the
> > +affected ones
> > + * are identified by the major and minor revision of the port,
> > +which are the
> > + * upper and lower nibble of the PCI Revision ID.
> > + */
> > +#define AMD_NAVI_SWUS_REV_MAJOR            GENMASK(7, 4)
> > +#define AMD_NAVI_SWUS_REV_MINOR            GENMASK(3, 0)
> > +
> > +static bool quirk_amd_gfx12_swus_match(struct pci_dev *pdev) {
> > +   u8 major =3D FIELD_GET(AMD_NAVI_SWUS_REV_MAJOR, pdev->revision);
> > +   u8 minor =3D FIELD_GET(AMD_NAVI_SWUS_REV_MINOR, pdev->revision);
> > +
> > +   /* gfx v12 sw.us revision id 2.4 - 2.5 */
> > +   return major =3D=3D 2 && minor >=3D 4 && minor <=3D 5; }
> > +
> > +/* Only log that the quirk applies, the suspend fixup below handles
> > +the flag */ static void quirk_amd_gfx12_swus_no_d3(struct pci_dev
> > +*pdev) {
> > +   if (!quirk_amd_gfx12_swus_match(pdev))
> > +           return;
> > +
> > +   pci_info(pdev,
> > +            "Switch upstream port (rev %lu.%lu), disabling runtime D3\=
n",
> > +            FIELD_GET(AMD_NAVI_SWUS_REV_MAJOR, pdev->revision),
> > +            FIELD_GET(AMD_NAVI_SWUS_REV_MINOR, pdev->revision)); }
> > +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_ATI, 0x1478,
> > +quirk_amd_gfx12_swus_no_d3);
> > +
> > +/*
> > + * pci_fixup_suspend runs before the PCI core selects the power
> > +state, for
> > + * runtime suspend as well as for system suspend.  Keep the port
> > +out of D3
> > + * only for the former.
> > + */
> > +static void quirk_amd_gfx12_swus_suspend(struct pci_dev *pdev) {
> > +   if (!quirk_amd_gfx12_swus_match(pdev))
> > +           return;
> > +
> > +   if (pm_suspend_in_progress())
> > +           pdev->dev_flags &=3D ~PCI_DEV_FLAGS_NO_D3;
> > +   else
> > +           pdev->dev_flags |=3D PCI_DEV_FLAGS_NO_D3; }
> > +DECLARE_PCI_FIXUP_SUSPEND(PCI_VENDOR_ID_ATI, 0x1478,
> > +                     quirk_amd_gfx12_swus_suspend);
> > +
> >  #ifdef CONFIG_X86_IO_APIC
> >  static int dmi_disable_ioapicreroute(const struct dmi_system_id *d)
> > {
> > --
> > 2.53.0
> >
