Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92756606A31F
	for <amd-gfx@archiver.kernel.org>; Sat,  2 Jan 2027 00:17:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T2nNYKuw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1696010EAC9;
	Sat,  2 Jan 2027 00:17:29 +0000 (UTC)
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com
 [209.85.221.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2830010EAC9
 for <amd-gfx@lists.freedesktop.org>; Sat,  2 Jan 2027 00:17:22 +0000 (UTC)
Received: by mail-wr1-f54.google.com with SMTP id
 ffacd0b85a97d-4f1416dd8a2so4205424f8f.3
 for <amd-gfx@lists.freedesktop.org>; Fri, 01 Jan 2027 16:17:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798849040; x=1799453840; darn=lists.freedesktop.org;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=GSLcKFV2YwgckCF0bR0nJthKbD9/WW07DqVqfObmftU=;
 b=T2nNYKuwvLYeI6elQ8n3LnXoEDzB8ldbaJuTzeaRRBhnM4oQVrQnNu0U1oLmjhYZCb
 wMIWY3K+gYv3Y2MOsyJGSik7s4VfEiw2wXhISc+h18An95T/dywmvFXsTDFxd2IeQd7V
 JZKxbdXE7/JyWcYvy3zXLoPcGKMZj+vE/tgWTJlYtr8koqtBouNvwHXn8goIbDTgqXlr
 2L0LD6PbDmh/2zip5Lkvddx9ts8S5xGwvdMlU1AoSvocU86WXtpt96fzKdmI0sSwff91
 pb+pH2Rp35/eGC9Xt+sGOXhrhDm5Gkr7N9KLsmt0gMhYKgBDjGW5afLt/qDq1Ow9WWye
 dZYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798849040; x=1799453840;
 h=mime-version:user-agent:content-transfer-encoding:content-type
 :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=GSLcKFV2YwgckCF0bR0nJthKbD9/WW07DqVqfObmftU=;
 b=UO111WwmLir6sDz7OgHcivTrlge3DTWyI8oogybPiSYrSaf3MQGyfv+6bT/EVYuiCL
 jRRDq2rurTNSvb6kiAN7QqVIBxwf9uujIUvkUAkrpjbYUTi1Kc7C/7sGRsQ5VUHZFMCP
 RA4We5vNKcix6CW1ck7DXaLCufYlAydPnfXcWG4HoQGv9wTGMKP6fKZFRKTvK6kfhFUu
 WVgvcWjXsw9djrIRa1rvxl6q0vOcSNfe+Ofb/mDSgRG8LLrckKnOhKgJOugGnqoowHMU
 Y17uAF3Hz9ykL2+d/OFSgitMFpZ3XLYnooZ20593LuXApqx0Sv9DUAE5riWKQnR47pNb
 lZhg==
X-Forwarded-Encrypted: i=1;
 AL+hErFT7tbQqMu6cs+ugM9lV4Gp6t+WvVi9fSt/vk8qPfQupwLB3StS6rxp59l9UalxfZPym4fKMPPQ@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGy5xYaZPiD17s9YmNcOan8HMcrDqCRNVRWK5LGnOFBB8ctX619
 CP9PKyiTA29w+f4xrXMC11upntf2k46toe4ngDP4eotc7WqNIzgtClgy
X-Gm-Gg: AZFdTZfcRd9OLia28Erj6dvljLldAK6yy8xNmIUWXwtncV1spAXoKw5RNpr/vLYFtjr
 DcHWyrxLrRmJXS2PM0WFbfjJFmLqNg7bOYQNvSl+MJvwiHtRUGnPrIBbeVkBc3OOpslKddvkLSP
 INGysxZqtHsVA1YCb2hoi+0RvtoOcJQZI5okEeZ7+Jr/b9gvmyw+qAXH6NXkFZajDhrKj34NaXZ
 JalOLRxgcHy+lQEj3MRHAUMkf45/DZohXLO0aFohzerBS/2H8zWtmqk9moUUiz/yLSsuaclKU1P
 ABQN9otoqE1GvVGgqw+YgY2bSEZPGrO2xQrAcEPGGOW37BY0/sHYDy4rwASxF187X9jnQg3dKvY
 N962qVuKnIyjMDDALa4YtoH9QBO0lAHI3q5u/qmyE3fO7EpbBntvmRbpsN0Msn1xww4ZcTwiEPm
 zICGYjVpD4ogDQXwM/SlgTg60btdJEnnrHH7HUhEq9jM6bcwhTc/5XDgIL6MEvpmzvifjU0uoty
 883Aeu+hbF0E7MxrTnXyO23SDV1dHuqkIXRh9vVhWqSWwzlo0iDyA4Sj8lgvu8aMZ30qlQGSTl8
 p/IAK3mfg3VAHAq/eztx86Veekiay3py4giRN5SxF1/K3Jxax7szVxJ4k8X6tdcJJvopTy5YFzo
 RUQPivX/Sh5ei3NCNHnAaZCMtkz1Pgmw=
X-Received: by 2002:a05:6000:2504:b0:4f1:5356:d8ed with SMTP id
 ffacd0b85a97d-4f15356d9c3mr39874122f8f.45.1798849040226; 
 Fri, 01 Jan 2027 16:17:20 -0800 (PST)
Received: from ?IPv6:2a0c:5a87:340b:a900:5d75:ba7d:6381:f5b5?
 ([2a0c:5a87:340b:a900:5d75:ba7d:6381:f5b5])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f13f133095sm47534868f8f.14.2027.01.01.16.17.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 16:17:18 -0800 (PST)
Message-ID: <f7f11ba52225fc0cae822c80510459bd5ece6417.camel@gmail.com>
Subject: Re: [PATCH] drm/amdgpu: subtract the VCE1 firmware signature size
From: Timur =?ISO-8859-1?Q?Krist=F3f?= <timur.kristof@gmail.com>
To: l1za0.sec@gmail.com, alexander.deucher@amd.com
Cc: christian.koenig@amd.com, airlied@gmail.com, simona@ffwll.ch, 
 pierre-eric.pelloux-prayer@amd.com, amd-gfx@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, Yihe Zhang
 <l1zao@zju.edu.cn>, stable@vger.kernel.org
Date: Sat, 02 Jan 2027 01:17:16 +0100
In-Reply-To: <20261230130508.4137844-1-l1za0.sec@gmail.com>
References: <20261230130508.4137844-1-l1za0.sec@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2026-12-30 at 21:05 +0800, l1za0.sec@gmail.com wrote:
> vce_v1_0_load_fw() copies the microcode payload with
>=20
> 	ucode_size =3D hdr->ucode_size_bytes - sizeof(struct
> vce_v1_0_fw_signature *);
>=20
> which subtracts the size of a pointer instead of the size of the
> signature object. On 64-bit that makes the copy 324 bytes longer than
> the microcode payload, so it reads past the end of the firmware
> buffer.
>=20
> Subtract sizeof(*sign), decode the little-endian length, and reject
> lengths shorter than the signature before subtracting.
>=20
> Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> Fixes: 3e5a1d5bb2ff ("drm/amdgpu/vce1: Fix VCE 1 firmware size and
> offsets")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> ---
> Testing:
> Validated on Linux 7.4.0-rc7 at commit
> 9e74372f2d5d53703018ea93805f0f3315399193 in a QEMU TCG x86_64 guest
> (-machine q35, 512 MiB, one vCPU, no disk or network device) with
> CONFIG_DRM_AMDGPU=3Dy and CONFIG_DRM_AMDGPU_SI=3Dy.
>=20
> The guest has no AMD GPU, and the VCE1 path is normally reached
> during
> amdgpu probe on Southern Islands hardware. A restricted test-only
> harness
> therefore fabricates the minimum amdgpu_device/vce state, resolves
> the
> unmodified static vce_v1_0_load_fw() through a temporary kprobe on
> its
> symbol, and calls it directly. It does not exercise a real PCI probe
> or
> a VCE engine; this is a software-harness test of the firmware-size
> arithmetic in the target function, not a test on AMD hardware.
>=20
> The synthetic firmware is a 12288-byte vmalloc buffer placed so that
> its
> end is at a page boundary. It has a 4096-byte header area, a
> ucode_size_bytes value of 8192, and a 332-byte signature at offset
> 4096.
> CHIP_TAHITI is selected and the signature table contains one matching
> entry.
>=20
> Before the patch, ucode_size is 8192 - 8 =3D 8184, while the source
> &sign[1] starts at offset 4428. The copy therefore reaches the
> unmapped
> guard page at offset 12288 and causes a native page fault Oops in
> memcpy_toio (RIP: memcpy_toio+0x35/0x50) called from
> vce_v1_0_load_fw+0x10f/0x150. The fault address equals the end of the
> vmalloc buffer, the source pointer RSI equals that address, and RDX
> is
> 0x1ff8 (8184). In five fresh boots this happened 5/5 times.
>=20
> With this patch applied, the same frozen initramfs, firmware buffer
> and
> call path return 0 and set keyselect to the signature value in ten
> fresh
> boots, with no page fault, Oops or panic (0/10). Summary: before 5/5
> page faults; after 0/10.
>=20
> On this x86_64 configuration memcpy_toio() uses string instructions,
> so
> KASAN does not instrument this source read. The observed symptom is
> the
> native guard-page page fault, not a KASAN report. The buffer is
> aligned
> at a page boundary to make the overread observable; a firmware buffer
> not placed there can read into adjacent memory without faulting.

I'm not sure why the huge wall of text for fixing such a trivial typo.
But the fix makes sense, thank you!

Reviewed-by: Timur Krist=C3=B3f <timur.kristof@gmail.com>



>=20
> =C2=A0drivers/gpu/drm/amd/amdgpu/vce_v1_0.c | 7 +++++--
> =C2=A01 file changed, 4 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/gpu/drm/amd/amdgpu/vce_v1_0.c
> b/drivers/gpu/drm/amd/amdgpu/vce_v1_0.c
> --- a/drivers/gpu/drm/amd/amdgpu/vce_v1_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/vce_v1_0.c
> @@ -201,7 +201,10 @@
> =C2=A0
> =C2=A0	hdr =3D (const struct common_firmware_header *)adev->vce.fw-
> >data;
> =C2=A0	ucode_offset =3D le32_to_cpu(hdr->ucode_array_offset_bytes);
> -	ucode_size =3D hdr->ucode_size_bytes - sizeof(struct
> vce_v1_0_fw_signature *);
> +	ucode_size =3D le32_to_cpu(hdr->ucode_size_bytes);
> +	if (ucode_size < sizeof(*sign))
> +		return -EINVAL;
> +	ucode_size -=3D sizeof(*sign);
> =C2=A0	cpu_addr =3D adev->vce.cpu_addr;
> =C2=A0
> =C2=A0	sign =3D (void *)adev->vce.fw->data + ucode_offset;
>=20
> base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
