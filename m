Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900891;
	b=Ll779sMjuZaNFRwcIelT32Yd4rXsqDHmy9nA2c89x5iO1PLwWx7vL7xMVvw3lugEINgF
	 8RSOXNszoOwpDtzhbqj5+eD7ZDeJcO7Yt3Ia4bjbP4WIXrXZYG9m7+Mkz5aOPxJe1CvKS
	 YhVey+BVpD0b1IufPuz0DSutpk8i+uwq2AYsSBfWO/ELKNwEV4+1TUMc0zDnejMMDq7XK
	 CEyeOTXqeiKUUpBIR8hdbg89Iyu85VmdzoIL3tRSTwnKjYWLf1OA/7Jf9BapdoD7k2ixL
	 tA/AFbhL31EJQc6O9MumFJpbt5NoKknxIsUB38cXejMkZKNzjLpgV4JmnCEl9s0//hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900891;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tbgAwseDwKMnmiZek8pEdu1W5/q+gERX/wO3cG7XNxE=;
	b=oJNf4DQ5+tsLIDUMhACC0DdjEUFNnEY+w9lpu8o/OU8OVOKWu8WJycCSp8Lhgb0itha+
	 KE0Q0dMDE5JfmhtxSlIYgdHpE3DRRELhZMmza+p4Rj/147Sai+kdfa7+3au6O6z5dc7jD
	 Tvar+z67h+9yJWymLOj3iphKf01AfjAM6fVFG6x42eSAhKoEAnWoBBv+MfHav2pc25/Qi
	 PBbTvbCSW7mlDmdKEC5l92fnv4J+NxUE8DBb9m93jzL6SGfqC2FO6yoHC+2sh9VOyxA+9
	 6yUfyYhoXp32Jv2wZPc+hgwd96NzHCeiD+HMSsMR/sbFI+bjnHDsWSyx6dTSqM92a2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=MP+GgPyn;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A4B96606A335;
	Thu, 10 Dec 2026 11:08:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4B96606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=MP+GgPyn
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 5DEB21476;
	Thu, 10 Dec 2026 03:08:07 -0800 (PST)
Received: from e122027.cambridge.arm.com (e122027.cambridge.arm.com [10.0.129.60])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 5FE463F7B4;
	Thu, 10 Dec 2026 03:08:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796900890; bh=ISrevsa3q796gLSSSFPLYKFU89CD1NTuvwJvX1cAAhg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=MP+GgPynY99C+1b16gbpJTgwd/SCEblpXMxNFsedzFWncStAcQpEqkSbuAHg3wuoF
	 7T7ENHb787o0eyd78UTTLEXX/kZrIbEyHZEEHa06SS56kaUhSddn+IQA8DN0FkabDO
	 Or2khy1najQwW0ao/F3icXPSe5Hea/mUD/5GS+p0=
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
Subject: [PATCH v7 08/11] KVM: arm64: CCA: Advertise private memory support for Realms
Date: Thu, 10 Dec 2026 11:07:18 +0000
Message-ID: <20261210110722.31693-9-steven.price@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210110722.31693-1-steven.price@arm.com>
References: <20261210110722.31693-1-steven.price@arm.com>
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

