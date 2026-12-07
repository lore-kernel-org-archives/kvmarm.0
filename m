Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633700;
	b=0Kfay4NP+rM5t3kujdRiaYSCfq4RVnrXpwgrqeho5W2B3Jnx9b9gFvz4C91jWr48Lod6
	 lTzYntvxwVUB+3PwmfFAGUVnGFqMk/DVt2m4zdjWyOEa8RLkNWGCvG+/8SxtVX1zn9KXJ
	 JQypq/SQmnR3C8xcSXJsXuKJxWUwEt62VZlEqxHtLc6U8Re2HVC8aDVlvRWuKv/30j1X2
	 eqPqg57T52dsSI9fNNmyFLSEof38LklemkrQvnuEa2K+Kc6NTrQqkNyC2Li/a2khCCdBu
	 EAPt8YMOVoGU36OImIAblPPPKFsVxUOBDa36oGkTH2x2US784yi96e6UVIDTOu2BtSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633700;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=jSYbX2125q6Xd9A/UjSDmw8cTqqeK2ZqpfcyVkRFscc=;
	b=25Pi1H1e1voptvjsA+VGVL3Wx+XByrmvOgJtFV6biFSByVkBluKGv6SKdjXX4Rx2T0Wl
	 VIcSWFVDdEmWmM8C2H3IpvmBVtZWkIdpmJwRWqS08RR7Wi3Z536hafC2GpJRS9mOYA4Al
	 u+8kuAgTHvF2wpOgOPj4VKq+SdqUQvJEZx3mNO2FAuI0gmzCosKFPgsLdG29yTN1FlhHK
	 E0rvcziZhIL6JpGYYuK6gz2IdOAc7vQuGPowFgtJqRyrxO4Xnfq509fcNGtISJVkpmi33
	 bM13zvGcIwcxshsYYt06fBYMXixn/94svZ0LhlnGOHVJD3E/TfJuxPINlmccjdUK7cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=L+wvo5ee;
	arc=none smtp.remote-ip=95.215.58.34
Received: from mta1.migadu.com (out-34.mta1.migadu.com [95.215.58.34])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46E16606A321
	for <kvmarm@lists.linux.dev>; Mon,  7 Dec 2026 08:54:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46E16606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=L+wvo5ee
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=gpzRMJdhrVErBOAnykpIMVEqHIuIgG9Imr5ZaCo+SPw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796633697; v=1; x=1797238497;
 b=L+wvo5eet/91KytoFd1SKDkjJ5VlmzeAgq7ljvhKusyk1AmUjXmKCd9YItWnL+P2x/tjNDKA
 U93jE3BIi899iS+HlFsBa0XMXrawMFSGRuwMiqqskVKKmWwBjDjK4OEepxSe3Iz0WVQyVuPO3QT
 tjl0pWiDk6IlC6aZr8oes0JI=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id ff9e6fe5099c9884;
	Mon, 07 Dec 2026 08:54:56 +0000
X-Mizu-Trace-ID: ff9e6fe5099c9884
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Quentin Perret <qperret@google.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Martijn Bogaard <martijnbogaard@google.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Fuad Tabba <tabba@google.com>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/3] KVM: arm64: Honour KVM_VM_TYPE_ARM_IPA_SIZE under pKVM
Date: Mon,  7 Dec 2026 08:54:53 +0000
Message-ID: <20261207085456.3756860-1-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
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

Hi folks,

Changes since v2 [1]:
  - Dropped the patch aligning the PGD of EL2's selftest VM. (Vincent)
  - Added patch 2, which removes map_donated_memory_noclear(). (Vincent)
  - guest_s2_zalloc_pages_exact() returns NULL on a failed allocation,
    rather than WARN. (Vincent)
  - Marked EL2's copy of the IPA limit __ro_after_init. (Vincent)
  - Rebased on 7.4-rc3.
  - Collected a tag from Vincent. (thanks!)

pKVM ignores KVM_VM_TYPE_ARM_IPA_SIZE and gives every VM the host's IPA
limit, so the vgic_init selftest fails on any pKVM host whose limit
exceeds 40 bits.

With patch 3, a VM gets the IPA size its VMM requested, or the default
40 bits if the VMM didn't request one. An out-of-range size is
rejected, and so is the default on a host whose limit is below 40 bits,
as they are without pKVM. kvmtool and QEMU request a size that covers
their memory map, and crosvm requests the host limit, so their guests'
memory and devices stay in range.

Patch 1 rejects a PGD donation that isn't aligned to its size, which
crashes EL2 today. Patch 3 lets the host choose the PGD's size and
relies on that check.

Tested on QEMU, with a 64K/PA_BITS_48 pKVM host on a 52-bit part, where
the IPA limit is 52 bits and EL2 sizes a guest's stage 2 at 48. Without
patch 3, KVM_RUN fails on a 52-bit VM's first access to a memslot above
2^48. With patch 3 the access succeeds.

On an M4, a protected kvmtool guest boots with the 32 bits it requests.

Based on Linux 7.4-rc3 (aebb727447640).

Cheers,
/fuad

[1] https://lore.kernel.org/all/20261105075606.367005-1-fuad.tabba@linux.dev/

Fuad Tabba (2):
  KVM: arm64: Remove map_donated_memory_noclear()
  KVM: arm64: Honour the requested IPA size under pKVM

Quentin Perret (1):
  KVM: arm64: Check PGD alignment when creating a pVM

 arch/arm64/include/asm/kvm_hyp.h      |  1 +
 arch/arm64/kvm/arm.c                  |  1 +
 arch/arm64/kvm/hyp/nvhe/mem_protect.c |  3 ++
 arch/arm64/kvm/hyp/nvhe/pkvm.c        | 51 ++++++++++++++-------------
 arch/arm64/kvm/mmu.c                  |  4 +--
 5 files changed, 32 insertions(+), 28 deletions(-)


base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.47.3

