Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE4BE606A31D
	for <amd-gfx@archiver.kernel.org>; Thu, 17 Dec 2026 16:30:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=nyl.ro header.i=@nyl.ro header.a=rsa-sha256 header.s=default header.b=c3VB6mGv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4273D113202;
	Thu, 17 Dec 2026 16:30:24 +0000 (UTC)
Received: from nyl.ro (nyl.ro [81.180.250.69])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DF6E8113228;
 Thu, 17 Dec 2026 16:30:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nyl.ro;
 s=default; h=Content-Transfer-Encoding:Content-Type:Message-ID:Subject:Cc:To:
 From:Date:MIME-Version:Sender:Reply-To:Content-ID:Content-Description:
 Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
 In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=a3V+aBBd/dZsJ7DOPvnquOH9gJ42++peLPThbV3RgRY=; b=c3VB6mGvzaB6soP+hDbx/jseWN
 FkOtVpUkLRrF5vqosL2iaqatfHHgnav36zxFpVAwCFnOfqDXJd1GAx+2cY5IHFMgyBnqJYydvuic6
 lq6lq9CLZwohW3lYTDCinpmTUKuvoccrdYA93DovyXeKb9yBLHcLSOZf4WFHyr8xwsqbEeuAzg7JA
 Ob356PyLtgnnbvsZxNZOzIqNNr/R+FsCEHSrNQsOnCqZkRz3Sc9xATleiKJw14C5TEj8mcv3T1XmJ
 78JQrJx6WmQ1WwvdKqQHQMZn04zDviljLelG46pzFHxkgRxzzZpQ/0k52sa4O2ceaQLK19ELFmdOz
 WYTLDvNA==;
Received: from [127.0.0.1] (port=39704 helo=srv.nyl.ro)
 by srv.nyl.ro with esmtpa (Exim 4.100.3) (envelope-from <me@nyl.ro>)
 id 1xeEMy-00000004uCc-1eSm; Thu, 17 Dec 2026 18:30:16 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 18:30:16 +0200
From: me@nyl.ro
To: amd-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
Subject: [RFC] Integrating Samsung Exynos 2400 (s5e9945 / Xclipse 940) into
 amdgpu as a platform device
User-Agent: Roundcube Webmail/1.7.7
Message-ID: <5e335e7b7256a266a4bc89bf875cb085@nyl.ro>
X-Sender: me@nyl.ro
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse,
 please include it with any abuse report
X-AntiAbuse: Primary Hostname - srv.nyl.ro
X-AntiAbuse: Original Domain - lists.freedesktop.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - nyl.ro
X-Get-Message-Sender-Via: srv.nyl.ro: authenticated_id: me@nyl.ro
X-Authenticated-Sender: srv.nyl.ro: me@nyl.ro
X-Source: 
X-Source-Args: 
X-Source-Dir: 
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi everyone,

I have mainline Linux (7.4-rc6) running on a Samsung Galaxy S24 (Exynos 
2400 / s5e9945, Xclipse 940 / RDNA 3) with working hardware acceleration 
in Mesa RADV (RADV MAGELLAN CARL) using a ported reference sgpu driver.

Rather than maintaining or submitting a separate sgpu fork, I want to 
integrate Xclipse 940 cleanly into drivers/gpu/drm/amd/amdgpu/ as a 
render-only platform_device APU reusing the existing GFX11 / SDMA 6 / 
GMC 11 / IH 6 IP blocks (with exynos-drm handling DSI scanout).

Before writing the patch series, I'd like your guidance on a few 
architectural points:

1. Decoupling pci_dev: Is guarding PCIe-only paths behind adev->pdev / 
CONFIG_PCI (so arm64 builds with CONFIG_PCI=n) and moving them into an 
amdgpu_pci.c helper file the preferred direction, or would you prefer a 
bus-ops abstraction?

2. Platform glue location: Is an isolated 
drivers/gpu/drm/amd/amdgpu/amdgpu_exynos.c with an of_device_id soc_data 
table (to allow future SoCs like s5e9925 later) acceptable?

3. IP discovery & VBIOS: When !adev->pdev, is it fine to skip 
amdgpu_get_bios() and populate adev->ip_versions statically from 
soc_data before registering the IP blocks?

4. Firmware / EL3 SMC: Are there any specific expectations for loading 
vendor-signed microcode via request_firmware() and authenticating it 
through arm_smccc_smc()?

Happy to send a small initial RFC patch series for the pci_dev 
decoupling first if this direction looks good.

Best regards,
Laurentiu
