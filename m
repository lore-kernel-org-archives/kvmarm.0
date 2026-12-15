Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325921;
	b=vhAfSXjPg/9zAZ/Zzz3UJ/E2HwgG1zF42PHs83HHymTe/wgQAUvjvBx6gg72U5JtwLpV
	 1WJ3FYuQtzm59v66Q7mNrr3jMmNpfgEHY8TU9Xi/y2gvAMcD9UfJzr51lNpbW+pvhk72P
	 Pb9ff725v3hdr3JMj42vN11PEsW5g3g2h/rPWxVEvgQOWKx4PkrFI0l9FH3LDMHI/VznQ
	 yEAXSEgxSmimYD4rh87E6OfqyeFaz09mQiminXnO11cud6GUbhK7ka5K/9zxMdsAEn0+J
	 bsHCMssmJlWOPxlEefEJuy4nXX8Sa3YSAuJuzYoV4+mZbk0nFXd4FwAxe2TBNCWOGgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325921;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=mCXZAdxDMziWQ/wpOSJQbVOpObwA/QkEnoZ1Xe7oUmI=;
	b=W3A3ForUXsJdqCdE70AzMS9LggBK0Nb9DKI3vKgXFx84a46KcXovh2SaQVqnosro0x9Z
	 9QavZtHejbNEBIdoptZfz/zcuM0oSXthoh0aPFBKv6zh4VTq2n/kugqyDg4AN5wb/FJ9t
	 wf8YUDDFW6QLhvTVwqfRNlxHSVC37BTNW0Jc79l0LLImP/vnJ83Obte8NtAKphexppcOx
	 PpFoRGh/ioITSUZzPxFipfaSHYybx2Tv2OaEe3CJL9gNjaBVc+4K3sEl86DXiJTcX9//h
	 s7p2ydLUe1ZEfLdi8QzfOXfaMJZsOkyMXpubW8y6CIavaur9oZe4hMdKfbT2l98JYGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nVqCvkKJ;
	arc=none smtp.remote-ip=95.215.58.124
Received: from mta1.migadu.com (out-124.mta1.migadu.com [95.215.58.124])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB097606A321
	for <kvmarm@lists.linux.dev>; Tue, 15 Dec 2026 09:11:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB097606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=nVqCvkKJ
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=88wOFK5duSlB66vSP8cX5JVDRQKyQRwGcS6Q7ihqN0M=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797325917; v=1; x=1797930717;
 b=nVqCvkKJ57VG5aSICDAZsmIzYvUBN9LsRUWRtQWRRx3LEZza16Sk3oVvV3M0qVDvoO2xuokc
 gcGMPCHB9bDORije0IDmlXKMu3tyA1QsWfE7YxCUt+egyDhx/bGygK1CJbcvSczkvnC+eFFcxLG
 fjvsjU0//G+CihVsk4HTxg8I=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id a358114297678426;
	Tue, 15 Dec 2026 09:11:57 +0000
X-Mizu-Trace-ID: a358114297678426
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Quentin Perret <qperret@google.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Fuad Tabba <tabba@google.com>
Subject: [PATCH v2] KVM: arm64: Retry a protected guest's fault when a pin returns -ENOMEM
Date: Tue, 15 Dec 2026 09:11:56 +0000
Message-ID: <20261215091156.2373660-1-fuad.tabba@linux.dev>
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

KVM resolves a protected VM's stage-2 fault by taking a long-term pin
on the page. For a page in CMA or ZONE_MOVABLE, GUP has to migrate it
first, which fails while another vCPU faulting on the same page is
pinning it too. pin_user_pages() then returns -ENOMEM and KVM_RUN fails.

Return to the guest on -ENOMEM so that the vCPU takes the fault again.

Fixes: ea03466e806fe ("KVM: arm64: Handle aborts from protected VMs")
Suggested-by: Vincent Donnefort <vdonnefort@google.com>
Suggested-by: Will Deacon <will@kernel.org>
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
---

Notes:
    Changes since v1 [1]:
      - Return to the guest on -ENOMEM instead of retrying the pin under
        the mmap write lock. (Vincent, Will)
    
    Reproduced on v7.4-rc3 with QEMU, by having two vCPUs of a protected
    VM touch the same CMA page. With a 10ms sleep at the start of
    migrate_longterm_unpinnable_folios() it fails in every run, and with
    this patch it passes. Also tested on an Apple M4.
    
    [1] https://lore.kernel.org/all/20261209082612.248647-1-fuad.tabba@linux.dev/

 arch/arm64/kvm/mmu.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index 1db10d8d6db73..82917dc9465ac 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -1875,6 +1875,13 @@ static int protected_pkvm_mem_abort(const struct kvm_s2_fault_desc *s2fd)
 		kvm_send_hwpoison_signal(s2fd->hva, PAGE_SHIFT);
 		ret = 0;
 		goto dec_account;
+	} else if (ret == -ENOMEM) {
+		/*
+		 * GUP returns -ENOMEM when it can't migrate a folio for a
+		 * long-term pin, e.g. while another vCPU is pinning it.
+		 */
+		ret = 0;
+		goto dec_account;
 	} else if (ret != 1) {
 		ret = -EFAULT;
 		goto dec_account;

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.47.3

