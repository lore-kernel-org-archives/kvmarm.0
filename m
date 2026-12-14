Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797240162;
	b=tNSQa6ua/zp9Z6+vbu/AUXUMIor+bva8sdqZVFsgT+EMvbU1AnvlL2R/AHtsoZ0ij+h5
	 0xiPogPVpy9TPfU1Wp1LZxnOIK2C3eOcGEfy16iybvJUMngOEv/InAmYKUI8aU6L0bqG+
	 rjZwX70PP1Y6Q2D5v+NS/LEx2NK36qvhP6f6XU9cHTTe044auLbbccbl3o07XMXLl43jT
	 h0FrOTa1GwWjx73UR3SLR9/l1RrCB+nhWD6KVLEZNLgPg65K9vdiCzQ49DHytuwr0OiQ6
	 gwnh8MnR1SnL3jg9yNvH9OuL69r2xkcNhfAQ9TSOixwwAsetfa2tpY93FvbpBzd/C1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240162;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=QcfN1PITQckughIAv4QKoOVs91J43UAkgS5Kk5laqow=;
	b=TS2SIy3GZiwwV/X+Tq5emVSiwdsbN7jT4SgojIuk2dawT/UzR8ZIAMnmR0+vPO72BunQ
	 g5H+H0bthFWq3KfNruUqgk81UBNTAjBuAXxQxIbD/BmY9g+0paOyxq0q1/qxNHsFbFCuy
	 zvalgYGMn5FMM/6RXCTERjbSHMp8gpz+CWl6S1g/34xcqXfN/bYtTHmqYNF5R7BI7v0gy
	 Er2L66UAb9nOTgbUh/LSM/adnSSQjtxI5f5YcQeG6Nrm8VQwE7gY8djt5XXWlItwQAVSS
	 bSKQRuXQ+rl0tXLbEL8w3Us0vdGj+iXPPRPbBf+ofVNiC95a97IwkJ22ikbIpL3O6tA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RiQ1v8a4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBDAA606A6AE;
	Mon, 14 Dec 2026 09:22:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RiQ1v8a4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797240162;
	b=2JrNbK5LJOfmgPnf2jqGzYua4lkvb98YLsh6UoW/4Ue7A5Fgw0XwQk/zYpsNeFDjyxCh
	 hKypBjuXWEspDyAL/sQS289V3PTH8o6GL7lRhX4mSN71XYMUSpXJ79ID43MbEhUBCEgf6
	 KK1EuYsrJ18fyLCbx6g6OAUJ305Xexw3ik0Zp16iU8ahKgpgmd/OfiSJNb+p5s1Jzo7xl
	 egesWmYKiJyvUgFvFBIUfIpV8jVBsSQM2SmdVOp0hRM69DO78BFOOdRpqXncgJqRL5YeN
	 vTVjQm/p/d/SG2rjTJi/jxw1HrfTISPMx4dsD/+yr16zSCH33OMYYnZED2ZJi28OSAg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797240162;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=QcfN1PITQckughIAv4QKoOVs91J43UAkgS5Kk5laqow=;
	b=vkb255RKD1hN7xHg9v6iDMo09AVYf5FldgDmOrHT+g2W+fxC5mgVX5d9Q2jtK6omqLnr
	 fOUc4H+VBa0xvBi4S2YP90C37tGl9mYG3La3rUWRWYJBjaSIajJpAhfv0iYicRdJR+USf
	 gejB1/Tyxx+SvOAbqz/TQCHx/dOlLTo7bP/KjbYg8SemiXAfjyneaku5BWPbqE6zNlPO3
	 Accl5bEFZ4lh0yex/r0VYhteSvDQKUKaSBbenET3uQ0VuAT9+XFkh161KUtQWKv9t5NtL
	 CqGNXPcRnXs6nxmQqtmld2/3J/8fhD3u9vgbt3TldH6ymolmNpWI1rx5qYUp/ZZniag==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D8E3A1F01566;
	Mon, 14 Dec 2026 09:22:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797240162;
	bh=QcfN1PITQckughIAv4QKoOVs91J43UAkgS5Kk5laqow=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=RiQ1v8a4rQzkRLASK5YKf84O/PelTS20L+ZsU2gVg7iJyTTOSH6SVBEQgiAiFUOJd
	 mVYw16g4GBIYGgWWj4dPXpiZ1dw/7/kJh+w+z3bo0IlB1til5AQ6+4bFX1+Gw7JGlH
	 gxnudRkUFBDl3z2JP+sYOQMToXXwmCaBupPyjX3M6w5BNojkxniljsry2buCjJIKHh
	 GoRqqCAe0wDiL94xhnqj3cipZ0OZrGesiB/+KrWC9bWJ1CdIXhsaItl5QvgSBPlD6Z
	 yuGM1oUpFFvRhDv9uHx5ZMmZ6+XQdWV+u12qo9bpOcbWcdsGosUH1M4uRylw+jPMQM
	 bSQ8QHyD6MACw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6AF8C53AB2;
	Mon, 14 Dec 2026 09:22:41 +0000 (UTC)
From: Minhang Zhang via B4 Relay <devnull+sesame_h.qq.com@kernel.org>
Date: Mon, 14 Dec 2026 17:22:36 +0800
Subject: [PATCH v5 1/3] KVM: arm64: Mandate CONFIG_ARM64_RAS_EXTN for KVM
 support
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
Message-Id: <20261214-kvmarm-resend-v2-20261208-v5-1-1c651d25174b@qq.com>
References: <20261214-kvmarm-resend-v2-20261208-v5-0-1c651d25174b@qq.com>
In-Reply-To: <20261214-kvmarm-resend-v2-20261208-v5-0-1c651d25174b@qq.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797240159; l=1557;
 i=sesame_h@qq.com; s=20261208-kvmarm-qq; h=from:subject:message-id;
 bh=A9bYWuLzzteXRQ9OtGgi7jLr3v2reo64eNpBbI7vQRA=;
 b=1fjt6DMrZ0XNyw7oQq/C0oeM48EH2oGyWmAiZ+Cot2YbRrPd7k06RBMij5mY1W3BQ+BztGygU
 v7sWCsFIeowD6fVYn2R6VBZvzgm8c9SxGOabSxaPSY2MLoUxmlgyoB4
X-Developer-Key: i=sesame_h@qq.com; a=ed25519;
 pk=3LJtvnpnyAoAfSPUlwnVpl5KvsgRTVX/LO+lD7i9MMU=
X-Endpoint-Received: by B4 Relay for sesame_h@qq.com/20261208-kvmarm-qq
 with auth_id=1795
X-Original-From: Minhang Zhang <sesame_h@qq.com>
Reply-To: sesame_h@qq.com

From: Marc Zyngier <maz@kernel.org>

When running on HW that supports FEAT_RAS without in-kernel support for
it, we end-up in the weird situation where some registers need to be
trapped because the guest cannot be shown any of the FEAT_RAS registers,
but the kernel doesn't know how to do that since CONFIG_ARM64_RAS_EXTN
is not selected. Bad emulation and side channels follow.

Rather than going after each and every register and complicate the code
to deal with this nonsense, mandate CONFIG_ARM64_RAS_EXTN when KVM is
enabled. Snowflakes that can't stomach the added kernel code can disable
KVM altogether, and I get some peace of mind.

Fixes: 558daf693e0c ("KVM: arm64: Emulate RAS error registers and set HCR_EL2's TERR & TEA")
Reported-by: Minhang Zhang <zhangminhang@kylinos.cn>
Link: https://lore.kernel.org/r/20261209-kvmarm-resend-v2-20261208-v3-0-ff55f7fc1709@qq.com
Tested-by: Fuad Tabba <fuad.tabba@linux.dev>
Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
Signed-off-by: Marc Zyngier <maz@kernel.org>
Signed-off-by: Minhang Zhang <zhangminhang@kylinos.cn>
Cc: stable@vger.kernel.org
---
 arch/arm64/kvm/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/kvm/Kconfig b/arch/arm64/kvm/Kconfig
index cecea0820e52..ed574d42700d 100644
--- a/arch/arm64/kvm/Kconfig
+++ b/arch/arm64/kvm/Kconfig
@@ -34,6 +34,7 @@ menuconfig KVM
 	select GUEST_PERF_EVENTS if PERF_EVENTS
 	select KVM_GUEST_MEMFD
 	select KVM_GENERIC_PRE_FAULT_MEMORY
+	select ARM64_RAS_EXTN
 	help
 	  Support hosting virtualized guest machines.
 

-- 
2.25.1


