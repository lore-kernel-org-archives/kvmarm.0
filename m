Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796467292;
	b=BrLAsq7+pA47hp0CQwS/kOS708S5IrcJBC6h3B4c6fUcoI3z6sXyK9AjZz19TGcuuZjm
	 oSsufbMlpogb+79HqIoh872+0wPmTrRNUv1OC9Ww02An+uMtktckOHEc2wcmmA1LQHVji
	 qnLM5CesMmTg+adoVmE0VHKZ4yjhI8j11j2kXGd753AZzHvhFD/fSgnvZdKJIIw3MKsyo
	 J3LhYXQ1JPr+a1ZpIXjXExjpIR6fAOo0sNIiCi0RdtASlTtJbgBya0cUOhc+2ybo04Guu
	 v7KFa7QaWKuTzQGPrmFmzH0cp7tG7keU7jv1Hi1lwW86YyCAv03ZGk7iYZgrx9BiWOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796467292;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-SA-Exim-Connect-IP:X-SA-Exim-Rcpt-To:
	 X-SA-Exim-Mail-From:X-SA-Exim-Scanned;
	bh=KDGMmCtrl7xVLYIpvDYP8DrqeyUDz8LYI5zMUskk4ME=;
	b=gSFud63medxR6vwKzn/MAmdTmCthMqVYeQccMYWXpJScbf9OMqn/RAiWyHdn82tWftq1
	 oXCv3YgPLExqUQUtC2JMjn9iyI3BYvt2p1VVIFD8nWHGGX/rgrw2OA77+9S+11g3YUOq4
	 Pyn9hmxq5r2F1hT5dQJcyGiqfYaKXIEan8kRztRuigs1IEQYTtqqYXOJa9D6BZHZceC1O
	 f6iqCXiCotLOJw8rlkpAm1qmnp8JYbTPMgdAVrFLmotxfl54z0uXIWTpboelG3Ejfrf09
	 xBKmLIj61ChJ7bc9eq8tTfzp4XHTA7zcrZipqAlSPivvHPTDktprBkMXpOZGV+8P6wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ViUAMakT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B997F606A68C;
	Sat,  5 Dec 2026 10:41:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ViUAMakT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71C121F00A22;
	Sat,  5 Dec 2026 10:41:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796467292;
	bh=KDGMmCtrl7xVLYIpvDYP8DrqeyUDz8LYI5zMUskk4ME=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ViUAMakTMBlEogZdzvFgEJo2nGybI9q2KCMnxUp38+kKs5tKDsJkiQUT+fvPflBd0
	 /wH633eBIaCT81aY95hEWBduGqoZ/SuBq7Kk+53j3BdlsFPv4silDy7GSGO2ZBe7ZI
	 QWes9XLHv0gTtv7rJ66y3GDKdopkUzQMU3xaOhTx8VAIPExdkrE6i3c98+iwR32uf5
	 GkicdR7cJzMVbz7Sib6sBzY32XPyGurYkdVq6Nq4JXLXDZh3dLWdl5DHy3ghyzcdbq
	 2Kw2jBxn2GJTBDZDtw6sLDw63kT1bxvruZmoFUHhFqlgrmJQ7olpjdw0k1vT42mCgm
	 5TG/XvNLmWZmA==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xZnCs-00000007USd-2sIH;
	Sat, 05 Dec 2026 10:41:30 +0000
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
Subject: [PATCH 6.18.y 1/5] KVM: arm64: vgic-its: Stop the VM when handling MOVALL
Date: Sat,  5 Dec 2026 10:41:23 +0000
Message-ID: <20261205104127.1431965-2-maz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205104127.1431965-1-maz@kernel.org>
References: <20261205104127.1431965-1-maz@kernel.org>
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
index 0f77c755b16f9..397c882609314 100644
--- a/arch/arm64/kvm/vgic/vgic-its.c
+++ b/arch/arm64/kvm/vgic/vgic-its.c
@@ -1399,6 +1399,15 @@ static int vgic_its_cmd_handle_movall(struct kvm *kvm, struct vgic_its *its,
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
@@ -1411,6 +1420,8 @@ static int vgic_its_cmd_handle_movall(struct kvm *kvm, struct vgic_its *its,
 
 	vgic_its_invalidate_cache(its);
 
+	kvm_arm_resume_guest(kvm);
+
 	return 0;
 }
 
-- 
2.47.3

