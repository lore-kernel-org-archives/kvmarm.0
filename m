Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796467310;
	b=l9+VJ9FoSZCwam1fN/W1vuhRgRXyIQ8fAnuzGDr4qXfwZ1HwciPvQU43k+l3S6FndctF
	 7lM8KoQoL7SWpFduom5GJYXBWIcxLxtwz6q818kNRr6sXuVs06U3Sef9LgLSeYkEEfiaV
	 n2Lu0J+ZzQZZiaM+29nFAdRTJDMRRO2y5SYfwqVpD4fq6Z8m+aikv8bCH5InEGjT0suiG
	 tVvlt6PDyHH1M7JqBuaJRL9xX1ZiQGdtpmlmFSNbj5/MRFWGwbA2IlR4bZ0DEY0CYUTSL
	 OWDEGK1yi+01HDRb/tZuM1gufP8DnNl3w3wBdRQ3ryaEa2o45sZ7QnU2hUKZTtwLt5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796467310;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-SA-Exim-Connect-IP:X-SA-Exim-Rcpt-To:
	 X-SA-Exim-Mail-From:X-SA-Exim-Scanned;
	bh=hDHz57f6nc82/mCYoaFxeWLmzsbgAsROsilpmg7JlBc=;
	b=yf7nBb8wNYB/fayzn9rrQhFW3Xl6xqm1J+BJxmgAlff3MEqse2mJHRBXXCuRp0AJ6Mev
	 ul2quHqKy+XY5wt7umjsC5OTdZjiAjbzcTVk7mpHcUXA+PMcZy/DTOFahUaUmTKu3LoJZ
	 dczQh41kLeMbookNqyY+m1jJVu8v0pX3BSyiSKJHmRvmchHEaqU5yz0Xjhzs1UOkbn4IS
	 Io4o4u3pqvY8vkvZxijqH3VkbvlZPSvU75cW9LObIMnTNv9lCa8PImClXE7RdFPhEZEln
	 UvwLH2TqEHwuglklm4CSt8yRPc91AGHuwA97MT+qPSt0DXp7kE2mDV9Vz7peBroBEAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BaFWdrNn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB521606A333;
	Sat,  5 Dec 2026 10:41:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BaFWdrNn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 985A71F0092B;
	Sat,  5 Dec 2026 10:41:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796467310;
	bh=hDHz57f6nc82/mCYoaFxeWLmzsbgAsROsilpmg7JlBc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BaFWdrNn1ozl2R/OqN7/r9GyVakrT8LKvJKQzQ9amt2iSYxdPN+CSVr9VP00RxR2r
	 fE1psq2Pp74K6vLSdF93/5SbFUd3Cyu2XirVS8TDOa6kF/R1Ur7elboxX8v+XFgcAQ
	 lDhs/3CU2z67dZ8cKtdURER9nVKsiMABru8qa9dgP3NGu/tHBqtPuqNz7NveXPZRhl
	 JpK+sjREsIbC0Z77vF1QCYWA/EowTdQCscI7DtjtG9Klxdhzye9fLC5QLj8Peg3LuP
	 PYU61FZMgFzEZ7pzGNoOyh2On6vxBRI5k7fWr2cvbnkj0ER87ceupuQIwqSZuvTgh+
	 cElkmbPWf7DtQ==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xZnDA-00000007UZr-47CK;
	Sat, 05 Dec 2026 10:41:49 +0000
From: Marc Zyngier <maz@kernel.org>
To: kvmarm@lists.linux.dev,
	kvm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Cc: Steffen Eiden <seiden@linux.ibm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Oliver Upton <oupton@kernel.org>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Paolo Bonzini <pbonzini@redhat.com>,
	stable@vger.kernel.org,
	Catalin Marinas <catalin.marinas@arm.com>
Subject: [PATCH 6.1.y 1/5] KVM: arm64: vgic-its: Stop the VM when handling MOVALL
Date: Sat,  5 Dec 2026 10:41:40 +0000
Message-ID: <20261205104145.1432112-2-maz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205104145.1432112-1-maz@kernel.org>
References: <20261205104145.1432112-1-maz@kernel.org>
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
X-SA-Exim-Connect-IP: 185.219.108.64
X-SA-Exim-Rcpt-To: kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, seiden@linux.ibm.com, joey.gouly@arm.com, suzuki.poulose@arm.com, oupton@kernel.org, yuzenghui@huawei.com, fuad.tabba@linux.dev, pbonzini@redhat.com, stable@vger.kernel.org, catalin.marinas@arm.com
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false

commit b31bce255a009b17c26bcada1f23c15ebc3fbff1 upstream.

MOVALL is a royal pain, as it requires us to iterate over all the LPIs
and move them around if they are on the correct source vcpu, and
requiring locking for each of them.

This locking can result in contention for vcpus that enter and exit
the guest, and hinders forward progress. In order to make sure such
process is not contended, just stop the VM altogether.

Nobody in their right mind uses MOVALL anyway, as this is a rather
braindead aspect of the GICv3 architecture.

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
Tested-by: Fuad Tabba <fuad.tabba@linux.dev>
Link: https://patch.msgid.link/20261015100539.1011760-8-maz@kernel.org
Signed-off-by: Marc Zyngier <maz@kernel.org>
[catalin.marinas@arm.com: adjust to the vgic_copy_lpi_list() based loop]
Signed-off-by: Catalin Marinas <catalin.marinas@arm.com>
Signed-off-by: Marc Zyngier <maz@kernel.org>
---
 arch/arm64/kvm/vgic/vgic-its.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/arm64/kvm/vgic/vgic-its.c b/arch/arm64/kvm/vgic/vgic-its.c
index b290ccd644e7e..5622c7edd172c 100644
--- a/arch/arm64/kvm/vgic/vgic-its.c
+++ b/arch/arm64/kvm/vgic/vgic-its.c
@@ -1460,6 +1460,15 @@ static int vgic_its_cmd_handle_movall(struct kvm *kvm, struct vgic_its *its,
 	if (irq_count < 0)
 		return irq_count;
 
+	/*
+	 * Bulk operations such as MOVALL are a pain, as they can clash
+	 * badly locking-wise with other vcpus entering and exiting the
+	 * guest, should they be affected by it. Stopping the guest is a
+	 * safer bet to ensure uncontended access and ultimately forward
+	 * progress. Yeah...
+	 */
+	kvm_arm_halt_guest(kvm);
+
 	for (i = 0; i < irq_count; i++) {
 		irq = vgic_get_irq(kvm, NULL, intids[i]);
 		if (!irq)
@@ -1472,6 +1481,8 @@ static int vgic_its_cmd_handle_movall(struct kvm *kvm, struct vgic_its *its,
 
 	vgic_its_invalidate_cache(kvm);
 
+	kvm_arm_resume_guest(kvm);
+
 	kfree(intids);
 	return 0;
 }
-- 
2.47.3

