Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048806;
	b=y9ioIa2vrtHFTFGNFWTGsWKvg64oyPZeBRc/VlCp1j6X7RGFeRHRGUc4bCpbGGAU0Myo
	 LGQZkyF1jUkjKDajlaFYm0a7kcQGR4v1PwfdTf8LXZjy3XP8ZoPgc2RT94qebmjg5aNS8
	 jjN6/8TpBM0kkMXD1f4GLFGhlIRJxz/HIp+y2QWdQTa7E9K4MpAnxHceNE1aaydz977LU
	 zfCRLCrfMqrH2zNAEz04zrMfreTUlXd1BermuPHx8QBtGGbuGQY+P/wp3fulsAndG4wb1
	 JAnfzTk5V7LgqTHENY3BzUnoMMws8Rf7I5G77YzGQRq7nvl8e0xwUatuyGgbGK9RFug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048806;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tbxHvokA4qqkr4MJRPjHxfCZR/5zSlj91OlEYo5rIsM=;
	b=IJTCzAi3YFhtm5XxZJqpszwwSQDv1XJVYKkF+0EwpyoTHOD20T51hxBu8QFEzk0MwIr9
	 rvvUqrN4XYEIlgzpD84Vcs5XZdeRCqWSgIiDKXI9ZzMF2Riv1fUYH2u+T83fLWe//HcpS
	 zBwgFnpt4acEDdgbu/kIvz9CKjKc9y6O+cVTHWsrw5MxG9kRfOsJMpRaIKLOc4iqYbEcu
	 Vp+m5jqKTYaNpkk57PIl2SjVR5I7P7KEw2bYMwz7hh0fOWA/PRVSsyJ8o/OJN+QrI5hui
	 G97cAJO4yQbP41K8G75W559b/9yNYj9oSNK32hBIbB82+lxp2l907kVWgpHQLTYN7/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=MWgp+qOz;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 337FD606A320;
	Mon, 30 Nov 2026 14:26:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 337FD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=MWgp+qOz
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id F1817169C;
	Mon, 30 Nov 2026 06:26:42 -0800 (PST)
Received: from e122027.arm.com (unknown [10.57.63.145])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id AC3843F7D8;
	Mon, 30 Nov 2026 06:26:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796048805; bh=sNX3KzQ3ZI+aRJFYef9j4i4VJqKl84c6T5TVCv8oPs8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=MWgp+qOzMBnbW1w7ObJwsk5yUzQDlf6QR1+t7YEapsLxPYra46Xdy+p7pUsol261y
	 jiH1W0/QAj0NaXfhvUUHuZkSdm9HMv7ZSWDMi+5ixnK++oXDsOsyKxufxliCN1GARF
	 /eLtfP3NI/8fNXM0IOpNYRAgA0soWX+5tXsgP1t8=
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
Subject: [PATCH v5 09/11] KVM: arm64: CCA: Advertise private memory support for Realms
Date: Mon, 30 Nov 2026 14:25:30 +0000
Message-ID: <20261130142534.219108-10-steven.price@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130142534.219108-1-steven.price@arm.com>
References: <20261130142534.219108-1-steven.price@arm.com>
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

