Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437929;
	b=UX6jPl4o/TI5Z2CXfshQZfRoGmg5aZair9anF1QU88cXP6zs708O5dFUXHh+JjQ6uGcn
	 ntLRaR6UyuwL0tQl8lh+u9rv6IUCL6pcOQXJto416opwwdaHYcujYOOpSPz5Rj8U16sWp
	 l6eQuTZTKC4AhVVecT1CyvY9uPGKD1ogX5/A83XPYLM9DpNwPfDiwm/dBQ/StEFZ7HwwW
	 3SgAnXKlsOVCB8p41aDSboKVY/88fv3jTbXlAojwvNlYc1NuuzZuP0lGSDrxsisezHpZN
	 ae9kGP8Vd5T+y+AzA0rwluw1YsrnWMukTZDJby0ToB6VutHAaT9mpabO9svY018tyFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437929;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xrwBIoSuAFxfpRA+Zzc8XMFdaBYRzLs0yo6jGpKIyxc=;
	b=QFibGrFaVVjsaKBEzLo7UAnqQd1c1Jhi2GcRndQExFbjVh6KI0j2mQz2u/wNFFrNuWRA
	 u7tx4anOXskDTqDQc83iC00wqSMNXON4wPgB7KVfdenSFB2SMHU+78RkipYc5BwZwtO17
	 H/keEfpHiGZOON/ulpxpdEKyUwetsjSeZe2r0WMVZTmG4OS1bFwBnK5zxFyoWc6MFwMoM
	 mH6bwmK0MkyuA56QkSvTpUNpa/vW68+bJ2I6NIm8JheAPXNrv0+QVPCrc43+u6w2H7/+b
	 LYfalnjWTKN28eLIrXiRHROelR34DidfUxa3IBvn0+/QGxqdca7KqzXqeo4boC1wbxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=GRogHw+j;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0C271606A320;
	Wed, 16 Dec 2026 16:18:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C271606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=GRogHw+j
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id AD1E71476;
	Wed, 16 Dec 2026 08:18:45 -0800 (PST)
Received: from e122027.arm.com (unknown [10.57.33.226])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 54ACC3F628;
	Wed, 16 Dec 2026 08:18:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797437928; bh=pAmOLJbM6tzNiJvsywOVSYh24DNjtsjbxoKE3H6mNAE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=GRogHw+jSchuhJknuB6x8IL2hrBc3qsDVyqOVDf9YlYT7rUwZrKVwuRNAGtfzCY6H
	 28tVj2JUU6EdnHi77p0rAzVuh0a5y+ivseRFscgBNswSkWnSkwfWwNMfSHfB6bGX4z
	 GLkYA2CB4MvUO05EtbpDwQXMBYfBXiNZGJX8HHAQ=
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
	Kohei Enju <enju.kohei@fujitsu.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: [PATCH v8 09/12] KVM: arm64: CCA: Advertise private memory support for Realms
Date: Wed, 16 Dec 2026 16:17:43 +0000
Message-ID: <20261216161749.161009-10-steven.price@arm.com>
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

Define kvm_arch_has_private_mem() so generic KVM recognizes Realm VMs as
supporting private memory. This also enables gmem_in_place_conversion
for arm64. Guest_memfd slots are therefore marked gmem-only even for
non-Realm VMs, but non-Realm private-memory requests fail the VM check.

Signed-off-by: Steven Price <steven.price@arm.com>
Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Reviewed-by: Kohei Enju <enju.kohei@fujitsu.com>
---
Changes since v4:
- Split private-memory capability advertisement from Realm memslot checks.
---
 arch/arm64/include/asm/kvm_host.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
index 3ddeddfacd06..55673d08e3eb 100644
--- a/arch/arm64/include/asm/kvm_host.h
+++ b/arch/arm64/include/asm/kvm_host.h
@@ -1607,6 +1607,8 @@ struct kvm *kvm_arch_alloc_vm(void);
 
 #define kvm_vm_is_realm(kvm)		((kvm)->arch.vm_flavor == VM_REALM)
 
+#define kvm_arch_has_private_mem(kvm) kvm_vm_is_realm(kvm)
+
 #define kvm_has_mte(kvm)					\
 	(system_supports_mte() &&				\
 	 test_bit(KVM_ARCH_FLAG_MTE_ENABLED, &(kvm)->arch.flags))
-- 
2.43.0

