Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437888;
	b=3zlfIRTVfltVCHTk8zntgP1G98nXp7V5BHdCyX4Sa8btEIzEzO11o2y9NyMkvzokM9kl
	 Eewi7ogziC6KSJwV1BZHK9VsMev3c5xfUXmqJiDESud64k1MJ1s/N9ZWI0wDoIszFz1JI
	 hxM0uJRp0eaBfErkJeZnD4IaCGw65vUu9+8FTd6H4Ydpzguy66vGI6vjD767I2kgRQRDk
	 GAt3q2YHQ8z6Fxb7M3EmA1wyiDLBmmq9gpYwRsT7UPCQ+2NCLGgk1+D6Tg3oiCZK0SmlB
	 9q/8VqKV5+Q8ftohy+G6Dx0cNR3a2/ramvhZCRERId/bnpbZKXxVuxpv2+4BSHor6zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437888;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jA0lq9gR0fJDe9D5OdEQIeImqrRueCbrDNRd0nI2RT0=;
	b=ThaajaeLKHXu5WYjEKfDsr1/GX2K9qOBkMpyRltXvd90fI8n3yLml8wqq/JBztqe2uC4
	 ZXA8wBLXX8dRRd88PTDs1bM2mtIB5LL3mrF7HWmVHzkd0cTPlc/8CgWbTYVL6bPfxIqsk
	 4YHpCJ6qWHC0CB6SQPfiTqIafhnSj6q3iAr9LDKnHbsEIgy+LoFndXHA0GgCyofbfJcV/
	 ODAuR3ht1HV1iKs+8HdT0d6ExZyszYu3mbgJz5Q+8DyWJIZ3C6rfqq/AXvvzZw2F3FIGR
	 04sf2Yc8T7DRLyhCwaXoynw/FsSrIbejrk89XtA511szxFxyp//+1/Aec6k9d9/nIFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=HRGOV+jh;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 11C69606A322;
	Wed, 16 Dec 2026 16:18:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11C69606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=HRGOV+jh
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B65BD1476;
	Wed, 16 Dec 2026 08:18:03 -0800 (PST)
Received: from e122027.arm.com (unknown [10.57.33.226])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 4A25B3F628;
	Wed, 16 Dec 2026 08:18:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797437886; bh=gzg88fICyERc/GMcXtPvVCgQr3qtHb54qj4MqGFyzwk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=HRGOV+jhA8Jsf/4we48lpBFTvYJbDzcqPmuWw2WWQF0oVZ42UlHx8pZpX1uZs3cuI
	 KyYhzcWEkX2EgJc00PB8is/Kk2vZOsz9P5cUv2SMmDE5q9KNTP6ta3mCZr6RNqDYWL
	 +y5sZjTAgnDKYb01QlehHF/uyHqF2dfetl3iuBKw=
From: Steven Price <steven.price@arm.com>
To: kvm@vger.kernel.org,
	kvmarm@lists.linux.dev
Cc: Steven Price <steven.price@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Marc Zyngier <maz@kernel.org>,
	Will Deacon <will@kernel.org>,
	James Morse <james.morse@arm.com>,
	Oliver Upton <oliver.upton@linux.dev>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Joey Gouly <joey.gouly@arm.com>,
	Alexandru Elisei <alexandru.elisei@arm.com>,
	Christoffer Dall <christoffer.dall@arm.com>,
	Fuad Tabba <tabba@google.com>,
	linux-coco@lists.linux.dev,
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>,
	Gavin Shan <gshan@redhat.com>,
	Shanker Donthineni <sdonthineni@nvidia.com>,
	Alper Gun <alpergun@google.com>,
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>,
	Emi Kisanuki <fj0570is@fujitsu.com>,
	Vishal Annapurve <vannapurve@google.com>,
	WeiLin.Chang@arm.com,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Kohei Enju <enju.kohei@fujitsu.com>
Subject: [PATCH v8 01/12] KVM: arm64: Reject stage-2 access flag faults for protected VMs
Date: Wed, 16 Dec 2026 16:17:35 +0000
Message-ID: <20261216161749.161009-2-steven.price@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216161749.161009-1-steven.price@arm.com>
References: <20261216161749.161009-1-steven.price@arm.com>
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

Protected VMs do not use stage-2 access flags. Reject an unexpected
access flag fault before calling handle_access_fault(), which cannot
make the mapping young for pKVM and would otherwise report the fault as
handled.

This applies to both pKVM and CCA realms, so establish the common
behavior before introducing realm stage-2 MMU operations.

Signed-off-by: Steven Price <steven.price@arm.com>
---
New patch for v8
---
 arch/arm64/kvm/mmu.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index 1db10d8d6db7..0607ee9dc5d2 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -2562,6 +2562,11 @@ int kvm_handle_guest_abort(struct kvm_vcpu *vcpu)
 	VM_BUG_ON(ipa >= kvm_phys_size(mmu));
 
 	if (esr_fsc_is_access_flag_fault(esr)) {
+		/* Protected VMs have no stage-2 access flags. */
+		if (WARN_ON_ONCE(kvm_vm_is_protected(kvm))) {
+			ret = -EFAULT;
+			goto out_unlock;
+		}
 		handle_access_fault(vcpu, fault_ipa);
 		ret = 1;
 		goto out_unlock;
-- 
2.43.0

