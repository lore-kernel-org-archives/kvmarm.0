Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796565281;
	b=XtOX6hNjO+A35H1kUlu9K0qoCrHWR58Af3bDogG8MI8hkRQcO65zq4dBwRVFBB180fs7
	 yXzlt8QgHxmCZRCPwxn7tKLoZvWiNtUc6OauuLJ6AvyFIZD4qUp6jgo3SEWOopqY+KGET
	 ymtivrMJXaCxG0t8ea2fJPfv9MfROGmpEoCl9PzC12F7FPUWNtl3MPWrt1f9OgrfWbauq
	 zFkkzs2V9HnYxDNCGZypobI7jIEqkRMIMd+CWBznrLGKZJXrnZz0JwoWizVD5c6cRPA6b
	 bqSppvPQfmhzJjISMkVi9uaiIgsWU5SQNBkKn3BA0IGPIg/Z9rSjku+GAoPw4iVpprQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565281;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qwY6kpfR3bLD6HiPtmAAkeFiI74UVF00CEMfFXacSX8=;
	b=TZhKv7TIhNCZra88YO6RFp8RbhjPsKrRJam8F4/cIjl+AidWMdaR63DdYOHX378F9E2y
	 fJHUOeesBGzltn23FXbYCjvxwQRBd3eaZ3IBZ2jttwI72oh0+ML5lBhfVqp7TCyCTaf0y
	 1zb0qu+JX13NbLDYrpOyRsSABUrx5cHvFp/HmDU+1j+hYFrDyLt+is7lL998ehKY4csiS
	 lG3WzxWkt7q00YepMytQuhuk/jiK3GU3y6flHA9Y1bKkDsXCXjgRqfdR7gQmfe/MW8THo
	 A40SlgbqiK/fNqso5d5WA4rEX4D/uoiox5CP49SPag0DL5ak5rBw103W+y48TjsVbHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=YkD2pwuK;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 400CE606A321
	for <kvmarm@lists.linux.dev>; Sun,  6 Dec 2026 13:54:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 400CE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=YkD2pwuK
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D15861477;
	Sun,  6 Dec 2026 05:54:37 -0800 (PST)
Received: from entos-yitian-01.Arm.com (unknown [10.168.196.233])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 9FBE93F632;
	Sun,  6 Dec 2026 05:54:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796565280; bh=HQ7BshDISJr1fMw7qo6utbRCZHDnhhwvlVj7YWZ+o/g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=YkD2pwuK1PaBrBAklzs33/1MaS+UvkGxJv0C38jcfinkWH4G1486s4RFnn5YNgjjW
	 zPJIE+8H0ic4eaAkUtrXsBnayao8O/yzxBybyu9JkINLBO81qQh8RNvriKzjAYO968
	 aQp6TBsiGVgiAYw19UauEym/qjuq5TzWWWsIOiv4=
From: Jia He <justin.he@arm.com>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Cc: nd@arm.com,
	Jia He <justin.he@arm.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Radu Rendec <radu@rendec.net>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Sean Christopherson <seanjc@google.com>,
	Shuah Khan <shuah@kernel.org>,
	Ricardo Koller <ricarkol@google.com>,
	Andrew Jones <andrew.jones@linux.dev>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 04/10] KVM: arm64: Check clearing the pending state of vSGIs moved to SW
Date: Sun,  6 Dec 2026 13:53:48 +0000
Message-Id: <20261206135354.1519499-5-justin.he@arm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261206135354.1519499-1-justin.he@arm.com>
References: <20261206135354.1519499-1-justin.he@arm.com>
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

vgic_v4_disable_vsgis() copies each vSGI's pending state into
pending_latch and then calls irq_domain_deactivate_irq(). Deactivation
sends two VSGI commands (disable and clear pending) and cannot return
an error. If both fail, the SGI stays enabled and pending in the ITS
while also pending in SW, so the guest takes it twice once the vPE
becomes resident again.

Clear the pending state of a pending SGI with irq_set_irqchip_state()
before deactivating it. On failure, leave the SGI in HW and return the
error so the VM is marked dead. All vCPUs are halted during the switch,
so the SGI cannot become pending again in between.

Signed-off-by: Jia He <justin.he@arm.com>
---
 arch/arm64/kvm/vgic/vgic-v4.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/arm64/kvm/vgic/vgic-v4.c b/arch/arm64/kvm/vgic/vgic-v4.c
index fd0e7b2521c8..b2fd23366aff 100644
--- a/arch/arm64/kvm/vgic/vgic-v4.c
+++ b/arch/arm64/kvm/vgic/vgic-v4.c
@@ -180,6 +180,17 @@ static int vgic_v4_disable_vsgis(struct kvm_vcpu *vcpu)
 		if (ret)
 			goto unlock;
 
+		/*
+		 * Deactivation can't report a failure to clear the pending
+		 * state, so clear it first.
+		 */
+		if (pending) {
+			ret = irq_set_irqchip_state(irq->host_irq,
+						    IRQCHIP_STATE_PENDING, false);
+			if (ret)
+				goto unlock;
+		}
+
 		irq->hw = false;
 		irq->pending_latch = pending;
 
-- 
2.34.1

