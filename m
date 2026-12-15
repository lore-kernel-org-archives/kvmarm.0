Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797352121;
	b=B4mTNw+TUFmmKYngTiuYZUWmiGFnxXO/hvqHPAvUGBnIHPaT4xCBn1hameqyCa5m/3fs
	 23gWXzkcBpZKFN4bM5e0X8Brjxz30rQ9B4x0Xud+YT2quB0OoO1B8gLvARVgrKaqNDn85
	 fJW3LC5Ppo/rdD5s31nqvc53RO3lHYnnHIX7swlR/v+42ZojMUdOKXBPvml3kwDfdgbUn
	 g+MMSNd2JOcZbcVh4IdX5+z7w7kr1/HlAXBsICqsd+ol3MsJE66su5rTcxDyEwx9T55j2
	 /NPHALgFJuQmd5p1y5+JWvzuiU4R0U/uJIc9ywXSQpxNMm2QcBLWzV4LviaGNb9J2TA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352121;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=mvIGH1vMAOkUYGOY2P6BUKeRH7oq815z2qDZNZp8MIo=;
	b=KJplHtvLHrTuZcWZ1EEas69ntv7E0XJJZEfuWcceotMd3y1cAemYPzoJxNgzzUdMyROe
	 59ZWjS3R0H3khgVNO7rFK7ALMCsHWPT48O/WGjmr4+PNk2muBOjRD7Jc4R6sfNA5tP5SG
	 vrMlJgWJgN2XUJcvU+AXfXFvPc9Ug+0/+2xQcZ3ecyEm2RLjJrW6R1q/GuWUtq5frjL2Y
	 HL7ulgkdye2m8Hr2qOJp91CD1M7ikOzOecPX685xsNS8dwDUhc0Y309wghcOcsmbcuoCZ
	 sAeTqTe0jyzQ1Dcli/hh91waP79ETHfuCroIVWLXpee2EXq5JE8oskHSMFZSvCpj8jA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HDTGuCIg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 865AB606A31D;
	Tue, 15 Dec 2026 16:28:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HDTGuCIg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797352121;
	b=jZo7Tsg3f23JzPYEFkZerIIZcNAM4oxStMtBVOcSDE01xxpl9x83HF6qKNCtfLmY+GKb
	 pvu8MOm5qdNBjLws+gGZvxMgKSzHjEa8fpH0DAvOs/bTmjG7FR9KzwOy6t/izSEKWQ+gc
	 9X+f0bU8KaBBXWpLuWc324D2DwiKc8loVNe0wbFQGH4RluNyifa8tfzbi90Rvk6EPuP4J
	 XhNvjrERZn6D+p1LOl6VHlq4gxbNdvQcRWgQg1bAg/oO18+l5A2jYVeTJkPlTzgUemGfT
	 yNXFK5rshLViy0xlD8jsEJVnlEx4jpJ18jocGs4gmP+btXTJiSXXgniVm6y3Pa2Ml3g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797352121;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=mvIGH1vMAOkUYGOY2P6BUKeRH7oq815z2qDZNZp8MIo=;
	b=Ei+yFN4RsArIrYN/GaiERG3DaQKs7HhyWw2R+ukzrtXop6NVFEqCVaiVxxJhVLzCdHbO
	 dI4m2j19DM0MrL/FaH35vem6UXnDjtCLGVBbF4yJNHIfJuQ8gdV73HxiTLnYqQQBvjWfI
	 3cRmt78fqCDu+Y2oOk4WkpVDVk/B090pGEwWHUUZ6RNrGT8CSgPcmtEMR+4T0X6llglQ3
	 F95RSEBJuhfL1jVmr1ge0UYxYnoEDtNxgiQaog4ObuKjyel6FbUO2ANp6ANusXZEUm9m+
	 Gwu/s4w1KU9ddayH19Oz5T92aZRvp8bISNtZOjFyNU8VtPp6xcURkcHW96hUud9YWnw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C99161F00936;
	Tue, 15 Dec 2026 16:28:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797352121;
	bh=mvIGH1vMAOkUYGOY2P6BUKeRH7oq815z2qDZNZp8MIo=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=HDTGuCIgn+bTtnC/HTQpKqinUx8ZmXgWU4m3VvNJrSJ7oVTE4nPSvC/rRLc4eTT3N
	 +cOyjJDHj57g/VwU9zOP0sybJBpoLQCJHFP0kanHhA0qmvBkfhi+cqOsC/hVAmbt3K
	 Nu5yDGzDyVJFawAnVdw3TelMyhKamTaR9fEIWb2uq2BWssLJV9PyxkdYTAwnWBaClA
	 rX2dIG7d90XWCxBkTWn737XIaqccncWnUqyyKZAgoUuWispqu4+2eI6dlmoxVgGVO5
	 /fCKnNqCyGLWFsAhzpNGyrRvLh6Cg3E3F4Wm5go4/XGs16dT2jxpuZnD4CUEWli/Po
	 ecd5BMu9m6EwQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2C78254269;
	Tue, 15 Dec 2026 16:28:40 +0000 (UTC)
From: Raffaele Tranfaglia via B4 Relay <devnull+raffaele.tranfaglia.gmail.com@kernel.org>
Subject: [PATCH 0/2] KVM: arm64: vgic-its: Fix ITS base address after a
 failed registration
Date: Tue, 15 Dec 2026 17:28:37 +0100
Message-Id: <20261215-vgic-its-iodev-rollback-v1-0-ebc0e005e306@gmail.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBBG4auUWTvQBBTqVcTFJPlbR0sjmRqE0
 rsbdfkt3tvIUBRG526jgqqmeWlwh47iTZYJrKmZfO9Pzrsj10kj62qsOaFyyfMcJD54gCRJkH4
 cArX6WTDq+3e+XP+2V7gjrt8d7fsHTOfb1nsAAAA=
X-Change-ID: 20261215-vgic-its-iodev-rollback-9eadadea0f9b
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, Eric Auger <eric.auger@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Sean Christopherson <seanjc@google.com>, Shuah Khan <shuah@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev, 
 kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797352119; l=1628;
 i=raffaele.tranfaglia@gmail.com; s=20261011; h=from:subject:message-id;
 bh=rVs2ViJiKGcfNNQ8F7MGhg0w0BPrc9ABRpvlq4Ou5Po=;
 b=WGVINOIa42G8TKzOTlr7YkSHy2CFGlcIIPErn6o6Km32Nzbrj4n+L7Mk75wmuTy+T8cKa6i/X
 t40lbbBIMiwA/AIIFUyw16wTWn5V1Jopf504b/gRV2wwXUP0Bhmb3FC
X-Developer-Key: i=raffaele.tranfaglia@gmail.com; a=ed25519;
 pk=mweuSGNM6vguCTdqa+aiHwMXdgk70suj2wolzCp6XGM=
X-Endpoint-Received: by B4 Relay for raffaele.tranfaglia@gmail.com/20261011
 with auth_id=1160
X-Original-From: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
Reply-To: raffaele.tranfaglia@gmail.com

vgic_register_its_iodev() records the ITS base address before it
registers the ITS frame on the MMIO bus, and does not undo it if the
registration fails, for example with -ENOSPC on a full bus. The ITS is
then left with a base address but no device on the bus: reading the
address returns it, the ITS registers stay accessible, and every later
attempt to set the address fails with -EEXIST, so a VMM cannot retry.

Patch 1 resets the base address to VGIC_ADDR_UNDEF when the
registration fails.
Patch 2 extends the vgic_init selftest to fill the MMIO bus with
coalesced MMIO zones, check that a failed ITS registration leaves the
address unset, and check that it can be set once there is room again.
It fails without patch 1.

vgic_init passes with KVM in VHE and nVHE mode, in an arm64 guest of
QEMU TCG with virtualization=on and GICv3. It is not tested on
hardware or in protected mode.

An AI coding assistant found this while reviewing the KVM/arm64 ioctl
paths with me, and helped me prepare these patches. I reviewed and
tested them myself.

---
Raffaele Tranfaglia (2):
      KVM: arm64: vgic-its: Clear the ITS base address if registration fails
      KVM: arm64: selftests: Test ITS base address retry after a full MMIO bus

 arch/arm64/kvm/vgic/vgic-its.c                |  2 +
 tools/testing/selftests/kvm/arm64/vgic_init.c | 68 +++++++++++++++++++++++++++
 2 files changed, 70 insertions(+)
---
base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
change-id: 20261215-vgic-its-iodev-rollback-9eadadea0f9b

Best regards,
--  
Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>


