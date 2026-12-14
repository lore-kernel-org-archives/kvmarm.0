Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797240162;
	b=YgIAYA60QZb6DSSxUjywVkDmU1EezhPt06ITFWxYeO+NPlkaQERxKixsoaV9aKVksuV/
	 9T+Qnl8BnOW1/q0PIbOp+aUIk0adsVh3YMGI6W7NllW6VDfl7EnyYMjs9mf8UiZNdcUtZ
	 D1AujN8E5YjyVjvtlrN/nt9l7I5HZTVBJQwhBsoNdnhIwLY2t5qSs/9YanhIF9cMS/s8n
	 pev/2Qfz5V1+rpYud//qqc5YwXaiSBR25zQeDl4lpkuaBc0MYj7Se1hnjoOmxZVm0C4g+
	 VMOMGQm1AVEzIf/RWZG37WYkMERf5KUCs3G7B0Y3n4VXnuxWbKqCe6t8c4/KvJgaaow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240162;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=eePOg+LatBBf7ws+WYeH2QHWakPRAjQwvoG6qgGN57E=;
	b=ZDJFYDcvQ+JuTdlPp3egeSXNcghWOV495H2Lm/yy3pBrVhWkUxy8teJraEuWgr12yEhq
	 TjDT5RMQxLjd/rR9kTq4ziH2ar07HP/owP0jmQxSrhKEOAEdcPLHZiLcwZEVuuV+Zw1fy
	 jI9N8XqdnzBy8Qn5NZHOnCcJKws9OXvq9j1gfvUUic6vCgEm30xXorwTmgszJrwerWKLD
	 0VnpWJ34YGuVygxkRqe2aWngIOCTtezkNshTv3JGJhX06NrKOOcr/+1U6wwEjG+bb37xc
	 FGogQr7bS3nOXnbKqK28xjYCetrIHZ6QLkN8OiYKU3lfD7t/vsOltIy5pcxqByUtjhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DYRWzD+j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4A40606A33E;
	Mon, 14 Dec 2026 09:22:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DYRWzD+j
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797240162;
	b=3pNREW9CdDyx5Q+yk1HhA9mBTOV0mKfH2elE7CSGJpQiuj+TBDhHkj98JRAWYrVaz22I
	 Rk4TUZzgxjdXT9zYHsvut14OUI8aTM8RZha/tgc1yIulCiKAOMQlTlYVtsPD7F0IiVtpv
	 X1UKSkIrV+CpA+T1S8hQEWmvtf7gR1hxJi7B/EnDsiNz+DIKvG6ysT+9tzjkK2u39PFN5
	 qzuu6k9Wz15XxeCxBhtGloJ/x3HYfCmgcoEbT8n/x2jslowhlV/qh7Hy5BcrJmM8UOlSU
	 t9a6SgPM6Su6NkNXcwPezvbOzbKrz4i8h5sTNyH7a8qc39+KFMYMgsVuoKyORBfYbEA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797240162;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=eePOg+LatBBf7ws+WYeH2QHWakPRAjQwvoG6qgGN57E=;
	b=Q7QPXl216xdv3lG7QUSkNOBk7lia69cvuBuXM0U2UcQfr5drJr4jlOTRKSwAnyY6Z5nQ
	 ZAUC4frza1ViLPqfuflfMK20f09g4lrGDVSlRs1M63jgGRxJg2Iw4JmMXxxW/M1nYD2gn
	 DJAzF63Ya3VruyUg91CwBcb8IQcHc3g5CJxvagECpTT/1v/jUqozgWVnMKQcHq1CjyAiD
	 P2jHIpUTZuX5GkfRm6N4k2LzSkz8aPsZMuIEShSx6SszSsZf4ugUQS+5zEmPCvv8lm2SC
	 00gXMS3pPa5NB2pzwjer2oIe5G2MViu7WFTkOfWkK7xkuhy/KRsHl7X6gOngOtTT62A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C84C41F01563;
	Mon, 14 Dec 2026 09:22:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797240162;
	bh=eePOg+LatBBf7ws+WYeH2QHWakPRAjQwvoG6qgGN57E=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=DYRWzD+j5FVFVY+xr77xYyZY06xOLORHrkdCwfF/zOkLt0Qx/mcvgWjlFrhqPbDP8
	 bxBfdGkm+1gPmvpxS/RZJdfivG4sPEPVEzeFYr7cSuQ7Vnc+D/I/3vSN8U3I+vlp52
	 wKYJ9K1y+xROs1iJMAXlmhnK/qBa1eduBoVRtplIjWn6j4510F5lr0kVowSypf7n9n
	 m1qRFCm3GzLnuJJqxh1hEGflyJzfHNQ6ma9XXJUkgeHQjj8SzCkh4Mny3Y0N7xSrLL
	 xVY1EZUPCuyTRm2cyzmMDQNSvccpIGpU97RU8FiNJy+BwoyOzYE273WHal3Pxl4Gyz
	 ZJIVZ24aZv8fQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2D1DB53AB4;
	Mon, 14 Dec 2026 09:22:41 +0000 (UTC)
From: Minhang Zhang via B4 Relay <devnull+sesame_h.qq.com@kernel.org>
Subject: [PATCH v5 0/3] KVM: arm64: Require RAS support and fix guest
 RAS/MTE state
Date: Mon, 14 Dec 2026 17:22:35 +0800
Message-Id: <20261214-kvmarm-resend-v2-20261208-v5-0-1c651d25174b@qq.com>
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
X-B4-Tracking: v=1; b=H4sIAFy1H2sC/43OQQ7CIBAF0KsY1mIACxRX3sO4oDBYYtoqGKJpe
 nehiY1uGnd8GN6fEUUIHiI6bEYUIPnohz4Hvt0g0+r+AtjbnBEjTFBGanxNnQ4dDhChtzgxvLw
 YUNw2lmjHOMr/bwGcf8726ZxzoyPgJujetEVMHJebMtn6+BjCa14isTL/6VMrfflMsOVC1I1VU
 ih6vN93ZuhQKUv7v5l9Zpzj3ElnqCTqh6m+GErXmCozmoC0UmmhDVmYaZre5pPqQGcBAAA=
X-Change-ID: 20261208-kvmarm-resend-v2-20261208-ce95dbd0af25
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, 
 Cornelia Huck <cohuck@redhat.com>
Cc: Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
 Steffen Eiden <seiden@linux.ibm.com>, 
 Suzuki K Poulose <suzuki.poulose@arm.com>, 
 Zenghui Yu <yuzenghui@huawei.com>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, James Morse <james.morse@arm.com>, 
 Ben Horgan <ben.horgan@arm.com>, linux-arm-kernel@lists.infradead.org, 
 kvmarm@lists.linux.dev, stable@vger.kernel.org, 
 Minhang Zhang <zhangminhang@kylinos.cn>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797240159; l=2133;
 i=sesame_h@qq.com; s=20261208-kvmarm-qq; h=from:subject:message-id;
 bh=W123xVHuxngvkUszRWkFULosIq/qFXaVwucMSV5/71M=;
 b=ac0XQYcO0G8OPnLo8vbcrxSCIZfhsGz9Q/hBb5ZPcgpHVbSlRfD3PQFwafFaPdA2xNIK764AF
 n0ShiF52IqeCXOUr77VxYorqQFkTmqjcEzNK5zBPLUfTIksKbtuzWUC
X-Developer-Key: i=sesame_h@qq.com; a=ed25519;
 pk=3LJtvnpnyAoAfSPUlwnVpl5KvsgRTVX/LO+lD7i9MMU=
X-Endpoint-Received: by B4 Relay for sesame_h@qq.com/20261208-kvmarm-qq
 with auth_id=1795
X-Original-From: Minhang Zhang <sesame_h@qq.com>
Reply-To: sesame_h@qq.com

This series makes KVM select ARM64_RAS_EXTN, clears the guest's view
of DISR_EL1 when RAS is hidden, and fixes ID_AA64PFR1_EL1 restore for
VMs without MTE on hosts that lack asynchronous tag check faults.

Changes since v4
- Patch 1 adds a Fixes tag for the commit that gated the TEA and TERR
  traps on ARM64_HAS_RAS_EXTN and links to the original report. Marc's
  code and description are unchanged.
- Patch 2 follows Marc's suggestion to skip VDISR_EL2 accesses for the
  nVHE host and simplify the nested vSError checks. The Fixes tag now
  points to 18fbc24707db, which introduced the state selection logic.
- Patch 3 is unchanged apart from the Tested-by tag.
- v4: https://lore.kernel.org/r/20261211-kvmarm-resend-v2-20261208-v4-0-a0e7d79a6ac0@qq.com

Thanks to Fuad for testing and reviewing v4. His tags are retained on
patches 1 and 3. They are not carried over to patch 2 because its host
path has changed. Guest runtime testing of the revised patch remains
pending.

The series was built for arch/arm64/kvm/ with ARM64_MTE enabled and
disabled. Configuration checks confirmed that ARM64_RAS_EXTN is forced
on when KVM is enabled and can remain disabled when KVM is disabled.
Local tests using the extracted save and restore helpers with mock
registers covered 2048 combinations, including host and guest contexts.
v5 has not yet been run in a guest, and migration has not been tested.
AI assistance was used for analysis and implementation.

---
Marc Zyngier (1):
      KVM: arm64: Mandate CONFIG_ARM64_RAS_EXTN for KVM support

Minhang Zhang (2):
      KVM: arm64: Clear the guest's view of DISR_EL1 when RAS is hidden
      KVM: arm64: Only clamp MTE_frac when the VM has MTE

 arch/arm64/kvm/Kconfig                     |  1 +
 arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h | 15 ++++++++-------
 arch/arm64/kvm/sys_regs.c                  |  3 ++-
 3 files changed, 11 insertions(+), 8 deletions(-)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261208-kvmarm-resend-v2-20261208-ce95dbd0af25

Best regards,
-- 
Minhang Zhang <zhangminhang@kylinos.cn>


