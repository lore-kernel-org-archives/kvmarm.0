Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796467288;
	b=2C1oPpEyAdAYvhi/MTKZzWnk6ILzpM8o0Rr3jpsA1hr7IcxzjvLQP855B4UbW89Ll60s
	 gSZh5FPXpmd8fzgrydCrmGbDvLs9ldfGpUF9ycp/O/q7t4LzkwkfqyZDIyranMSZlhDeN
	 4YTSotomgo5hHGncQxEhM6vLmN9I+XDSxZwP78oNmCs+X+RAzWbUkHQF8Qi/mVy93iKt6
	 nxeBd2COSmNCVW5629Cwes/1c01eJCkj1BMjETQIuZoaEjVD1+h0GDWW9aQawQy4nXhkL
	 4TeFrNrr5Q8WhwBz6+icH1V+SbI+14mckhzFk7UCJIHHzgvdf2s05dO4DKmltrlu3mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796467288;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-SA-Exim-Connect-IP:X-SA-Exim-Rcpt-To:
	 X-SA-Exim-Mail-From:X-SA-Exim-Scanned;
	bh=gqUCjlOAwoLoahb+WD8FIbonJWPtjG+QpPlv15H9rO4=;
	b=A3VERG7Z/SgaDhzE0rA5xjvXKJGOm0JnxBxnMjqZ0E0bxX+EkhbUGlI5cyM0hPICkBzg
	 4MG1dozCJquhbbsMV2Q9iFS61K8/wMjCpaDLBUgJFwcuCXkz4gIEqwEW0Fl705aj/iiYy
	 MwiQwXL4kzTValcFwOUyGATOmy7DAC3ZLuDMKad1Ur91LIVJP0aMHjIqcotRf7tWoSpXw
	 s0uo5rqYoTuu3e0l8i+/SfFobpjmPwh5XMDK0Zzz5ncP6ZibM+310QW9sBMMmAAV92Pzr
	 mSwwHsaIyny0DKgyFF/3zdAdszjJXXdnfuO1mX9uAP3Qklin2v/eRQpOgw4ez3l1bkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dHDfoCbA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6407C606A333;
	Sat,  5 Dec 2026 10:41:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dHDfoCbA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 117B91F00A12;
	Sat,  5 Dec 2026 10:41:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796467288;
	bh=gqUCjlOAwoLoahb+WD8FIbonJWPtjG+QpPlv15H9rO4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dHDfoCbAKfbugiK3B9BRfkYICuFMjO0ByNURvja7rodfdkg5bxSmSNAKtI9h82M9z
	 g3sP/fbpoaK5uOTadEJ3tbQ6yXtYhcO/TomYSHMdvz3CA45qYFVM25g9yOd2U7Lgy0
	 D6QwjCbRw9TpP50/ZiBOV9ewaIh68w7Ui4VAZwQVI2zgrZQYTKB+dCGAo63M/n5Vn+
	 XTCUPmJANPb5j0iIRNCjXAzhA0UDDKEYduMXYXhoTcLL7h9EtBwIAmJUYqey62U6hX
	 kqXPATz/Ma7c1pV0PPejlvHvYOt+cGiBeMSiLpu6ZgUApqcLe5EzyML+VIPZLRUA2V
	 5Of6PducWTHIw==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xZnCn-00000007USJ-3yje;
	Sat, 05 Dec 2026 10:41:26 +0000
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
	stable@vger.kernel.org
Subject: [PATCH 7.3.y 1/5] KVM: arm64: vgic-its: Stop the VM when handling MOVALL
Date: Sat,  5 Dec 2026 10:41:13 +0000
Message-ID: <20261205104117.1431915-2-maz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205104117.1431915-1-maz@kernel.org>
References: <20261205104117.1431915-1-maz@kernel.org>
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
X-SA-Exim-Rcpt-To: kvmarm@lists.linux.dev, kvm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, seiden@linux.ibm.com, joey.gouly@arm.com, suzuki.poulose@arm.com, oupton@kernel.org, yuzenghui@huawei.com, fuad.tabba@linux.dev, pbonzini@redhat.com, stable@vger.kernel.org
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
---
 arch/arm64/kvm/vgic/vgic-its.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/arm64/kvm/vgic/vgic-its.c b/arch/arm64/kvm/vgic/vgic-its.c
index 642dd6d0eb333..73d7aa700687d 100644
--- a/arch/arm64/kvm/vgic/vgic-its.c
+++ b/arch/arm64/kvm/vgic/vgic-its.c
@@ -1401,6 +1401,15 @@ static int vgic_its_cmd_handle_movall(struct kvm *kvm, struct vgic_its *its,
 	if (vcpu1 == vcpu2)
 		return 0;
 
+	/*
+	 * Bulk operations such as MOVALL are a pain, as they can clash
+	 * badly locking-wise with other vcpus entering and exiting the
+	 * guest, should they be affected by it. Stopping the guest is a
+	 * safer bet to ensure uncontended access and ultimately forward
+	 * progress. Yeah...
+	 */
+	kvm_arm_halt_guest(kvm);
+
 	xa_for_each(&dist->lpi_xa, intid, irq) {
 		irq = vgic_get_irq(kvm, intid);
 		if (!irq)
@@ -1413,6 +1422,8 @@ static int vgic_its_cmd_handle_movall(struct kvm *kvm, struct vgic_its *its,
 
 	vgic_its_invalidate_cache(its);
 
+	kvm_arm_resume_guest(kvm);
+
 	return 0;
 }
 
-- 
2.47.3

