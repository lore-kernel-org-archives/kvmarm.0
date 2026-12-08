Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692282;
	b=u90MtwHpizV3km9V/2NOa9pSHBtSxlv7yn/YSdbPnSANabNIw/PWzL0cdIZ9oHNteKKz
	 QVoSiHNrdH2GrQzUB2PyYc7sHSA45vKRMKz1o030oisfxvCC5XSaujq9kEPU0Kre/luce
	 ZwBtSvvFDr94obRZDC1QdhUloHmLA4+1IRKP+uPa7Wi9F6YQ/+wZgRXZonGK8LEYGaOBi
	 1ghRdQbH+qb1LSso5SxKbIesRZ0wxM2BfGPLN2bVaLazj4iiGUBLR1NcM4VnPH2TubZ+4
	 2FhfPowVRgiok9VC8Qx68qJlNHXQvT06k6sD1EcISa02Qj6MDxKU9/X1ncnVhNEYyDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692282;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j+dCKikhTbeU2DUAZYoshVEqTdO9Lx7ETXtCDMYT1WE=;
	b=4cl1elVvw40I8MqnO/gjx5aWKiZIldT8H2y1av1mMnsYAPuI6FwkWzPzg+mDQBUr6ldW
	 53BhtcVX42vhGSiKtcrs19UyVz2Zqe17UMXfmDW4vALCirAyi7cVZsXrmtRH/RPaxkoG7
	 rZS23htiVhsw5FcwspXn58zi/KoYYfqFNiGLE7FiRDiLQ9dqhYWzyWL4DRf9aORl4klqZ
	 S/WBX09uXDJ/35SIcq4e5skfPRFjuuoREZBrumhYs88v1IxCzWGa9jI4HoGlMbaReTvrM
	 +0RUHW5N7b69IGOUvgDXG5xi03bgss8p94yLTB6pgc31hjLNGBnlL9zfmnTEP29B2eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=CE26SC52;
	arc=none smtp.remote-ip=162.62.57.252
Received: from out162-62-57-252.mail.qq.com (out162-62-57-252.mail.qq.com [162.62.57.252])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38943606A32F
	for <kvmarm@lists.linux.dev>; Tue,  8 Dec 2026 01:11:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38943606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=CE26SC52
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796692269; bh=j+dCKikhTbeU2DUAZYoshVEqTdO9Lx7ETXtCDMYT1WE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CE26SC52ZDC8BrPSb4cQR8RIKkOSnWDCeLfoQbzQIcWQxVvAMSJsfE54eOVdj91kl
	 T146Vml+e6sZtpgrOixrF4tvLx+ikANFXglbLSNvuKBOHDgCLbh1GzyiZnFfJnJ8Ro
	 x/TeX7vKmHXhLTo/lOATHvVO+jCOZlAq2pOzPXe0=
Received: from localhost.localdomain ([116.128.244.169])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 2491DCD9; Tue, 08 Dec 2026 09:09:09 +0800
X-QQ-mid: xmsmtpt1796692149tnzu2vqp8
Message-ID: <tencent_1EE9D143682071CF561664BC2FB95E0DFA08@qq.com>
X-QQ-XMAILINFO: Oe9/1JPKpoV3+tVwlWzip0HCSsPBzWFol8yY9S+MWh2OZQlgW7F9Ox95qMFg9r
	 lSv54TlJ1qpKlo523pRxMMrsHsBWC6rt8yGU2tnYVfCcdlbTFYG3g97QNpDoZW3DiyEXDE2Qd5N/
	 Apa0ZE+Qqf+oEFud8KY5M503mnTmZpoSEULbyCxf4pZRy0//tISN8sAhtkafHQPIDgN4ZUvrbdMr
	 qRRfEoaDMhCO5TZQ0/SMjgGuIDVvoDbCXaDIp+M4SDPvpZ+rugNH6yPBZ8pdI49msDL0jPBfQ1Mj
	 2hZg+b2wBNTw8aoXuiFd1fiM7qm0I07pcXAoTmV2g3fuPNZ9LjgRRdzU0Zxy920xghgEzsKi1zmE
	 iA5oxlNBMDLRWM9s7xqtT5sjNCxCux/c+r2mAR5GOR8Ljh594v8CpEA3VpvXwEvvR4TZfoMtLh/T
	 N2GyB6aFRlcZ3Qia2nly8OsQ0DLU26bUChtJoysv/EC9cE/LBnqOS+yfYa4kIIaahhbdStxoK+Pt
	 iKYF3hceywZf9rl5nxpi8UA7VMt3kR1i0Ul2H2rqOvlX8fikackoxAecQcCQaecul+p4kWZcy97X
	 OV1uWNia6U8hnPa7nqwJclWHegV2gpsVAI3M70NoF3JAUnv5Pb3cePeEaX6KP8oP+Nnx1XMsaJZw
	 cPotE/R59aWcUwdLi+zwtaJV0V+1WwuzV+uVQAiGCPMyua9neGS+tMDlUvwEQKvkPfHz5UJ4DYjr
	 mty1eleG0ljCCmE8kGOR6EMf86gNLZVk4lxVuA+Ana3jOnMCm8qPJ1HQDsurZ3BdDWKM4LCeyoDo
	 c335fx0gMxnRwZSgCfRxPOW1a2cy/s49muUQy2KXo1r1jLWrHkQA9bJTYIpzDP/bsvsYk2ewpyvh
	 zhXfPGkyQ1oYmLCy38eMaRDcvTjTkUOmCYky2lr1F01zVVcmhLZaQrqvwQU2TvoDgq1cNACoX9c/
	 AAWqiv5boHXYHBvnqc7XQTDoyD1fIeEn0eumjbmFBbH9FMKmmsE4XsD1nKcMxoikzKw/cp2xM=
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: Minhang Zhang <sesame_h@qq.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Christoffer Dall <christoffer.dall@linaro.org>,
	James Morse <james.morse@arm.com>,
	Ben Horgan <ben.horgan@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	Minhang Zhang <zhangminhang@kylinos.cn>
Subject: [PATCH v2 0/3] KVM: arm64: Fix RAS trapping, DISR state and MTE_frac validation
Date: Tue,  8 Dec 2026 09:09:01 +0800
X-OQ-MSGID: <20261208010904.51444-1-sesame_h@qq.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <CA+EHjTxa8D_iBj1+zPdkUgMioKTdnmoVis8bzrf6_kP=Y+xjiw@mail.gmail.com>
References: <CA+EHjTxa8D_iBj1+zPdkUgMioKTdnmoVis8bzrf6_kP=Y+xjiw@mail.gmail.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Minhang Zhang <zhangminhang@kylinos.cn>

This series fixes RAS trapping, virtual deferred SError state switching,
and MTE_frac validation in arm64 KVM.

Patch 1 traps RAS error record accesses whenever the host's sanitised
ID registers report RAS, even with CONFIG_ARM64_RAS_EXTN disabled. Both
host and protected-mode hyp HCR initialisation are covered.

Patch 2 is a separate fix requested by Fuad Tabba. It saves and restores
VDISR_EL2 based on host RAS support, rather than the configuration-gated
ARM64_HAS_RAS_EXTN capability. With HCR_EL2.AMO set, guest DISR_EL1 uses
VDISR_EL2, so leaving it unswitched can expose syndrome state between
vCPUs scheduled on the same PE, including vCPUs belonging to different VMs.

Patch 3 only applies the MTE_frac compatibility rewrite when KVM's
sanitised MTE field reports MTE2. It retains Fuad's Reviewed-by.

The fixes address separate paths. Patch 3 is independent of the RAS fixes
and can be picked independently, as Fuad noted. Patch 2 does not depend
on a source change introduced by patch 1.

Changes since v1:
- 1/3: No code or commit-message changes (formerly 1/2).
- 2/3: New separate VDISR_EL2 save/restore fix following Fuad's request.
- 3/3: No code changes; add Fuad's Reviewed-by (formerly 2/2).

v1 cover:
https://lore.kernel.org/kvmarm/tencent_7F4786FE41389F6D2DF278CF72951B9CD209@qq.com/
Fuad's request:
https://lore.kernel.org/kvmarm/CA+EHjTxa8D_iBj1+zPdkUgMioKTdnmoVis8bzrf6_kP=Y+xjiw@mail.gmail.com/

Validation:
Based on Linux v7.4-rc5 (fe6ff8d5d675). The host sys_regs.o and nVHE
aggregate were build-checked with CONFIG_KVM=y and ARM64_RAS_EXTN=y/n
for v1. The new VDISR code was object-build-checked in both VHE and nVHE
with ARM64_RAS_EXTN=y/n; the retained build objects match their logs.
The final three-patch sequence applies to the base and produces the
reviewed source state. No full vmlinux link, KVM runtime testing, or
hardware reproduction of either RAS issue or the MTE issue was performed.

AI assistance was used for source analysis, patch and message drafting,
and local validation/review. The analysis and drafts were iteratively
checked against the source, review comments, and build logs. Assistance
included tracing configuration-dependent RAS gates, nested/protected-mode
paths, and preparing this respin. The new VDISR helper and its explanation
were drafted with AI assistance. The submitter has reviewed and signed
off the new contribution.

Minhang Zhang (3):
  KVM: arm64: Trap RAS error records whenever the host has RAS
  KVM: arm64: Save/Restore guest DISR_EL1 whenever the host has RAS
  KVM: arm64: Only clamp MTE_frac when the VM has MTE

 arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h | 30 +++++++++++++++++++++++++++---
 arch/arm64/kvm/hyp/nvhe/pkvm.c            |  8 +++++---
 arch/arm64/kvm/sys_regs.c                 | 17 +++++++++++++----
 3 files changed, 45 insertions(+), 10 deletions(-)

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244

-- 
2.25.1

