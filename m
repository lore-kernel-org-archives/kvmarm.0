Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804785;
	b=BheLBHKv5o24f2q1kZm6dQ3SrqY6ZnYs706oXhx4lDIPJQ4CDYeR15txk/pZAAE/oQLo
	 eeGkePsLiXgm1vqGXD6xmvZ67wxNDu27fMM8QJhpifLVVs+EGLZcjeAkR/yPGzL8qVSlb
	 ETpQbOKMijyFRGA6ee5Q/HbFuSDjrTXnWPl8bf1v2aCct0C7QRyI+0fa/VFP7C8KOcAP8
	 4+NMZvrAkrjIjVp2vGov9SFN1JGPagN4koyE5b6aL78vwjBrN8zl5qdIIqcRNJNhfopas
	 ihMDP2IX+mtsIehZbJdWpCa/o9OYk117mBu0L7elNpC7a3EepcqmxM1Eu0r6zZWS1lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804785;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=WYTt0z4zkjyhw6DfatBdBXRAAIUmQB50P0fFIDReaZQ=;
	b=24YIn+J6+JVk43oxdGHeptXflCindQvgHXAEK6rH97YYpZ1OzHLE2kLfwpMncV7z+/iH
	 ndw/l1xvcfbzD8LFxs2sj3MNR+h9Du1ODYvEPw1JhIHP2DGkSFmJK2Ml2ZOqcQFuBQROg
	 6JZgp33Ruo3GfnM+gg3JgHfpMR6Lhscr/mUDBwj8g4aI8aTq22z+ViJPvUrAJf+i69wXQ
	 jPz+gCykroY+OXSKIjT73UtjCxEIeDmfqYfYP4NtNw2ZwrFOmar1I62wgII0d8+hwXUiK
	 eVx5POol5l3ZdHpsuEHORyGT3wwTYlqALzQB43jzSCmtFvEcgkNnf/Hn9qcvTGuYHUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SVmqwMic;
	arc=none smtp.remote-ip=95.215.58.152
Received: from mta1.migadu.com (out-152.mta1.migadu.com [95.215.58.152])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EAE2606A335
	for <kvmarm@lists.linux.dev>; Wed,  9 Dec 2026 08:26:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EAE2606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SVmqwMic
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=qFLAjaolg4VL5wx/KN8SBkOa0tJmvzlfuMmylJtdZSE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796804780; v=1; x=1797409580;
 b=SVmqwMicpuOQgUA35EXe5yxocd+i+E1bTVo17XQWtJVnpuO5s4SINNn3WEMpaX9t64P8rwKa
 1Q7IXxA7zVPOPaNGtx+zWtRHkT+JpDsWTH2Bsg04hG99H21o9PnW7gzzN9y28eNG1GgJcZV0b6N
 M/Pt6ggsJCS4oZdUl4jfpGrE=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 61a39626df70cb40;
	Wed, 09 Dec 2026 08:26:20 +0000
X-Mizu-Trace-ID: 61a39626df70cb40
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
Subject: [PATCH] KVM: arm64: Retry a long-term pin of a protected guest page on -ENOMEM
Date: Wed,  9 Dec 2026 08:26:12 +0000
Message-ID: <20261209082612.248647-1-fuad.tabba@linux.dev>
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
on the page and donating it to the guest. For a page in CMA or
ZONE_MOVABLE, GUP pins it, finds that it has to migrate the folio, and
drops the pin to do so. However, if another vCPU's pin_user_pages()
holds its pin on the same folio, the migration fails and
pin_user_pages() returns -ENOMEM to the vCPU that was migrating it.
That vCPU's KVM_RUN then fails.

Rather than return to the guest to take the fault again, which would
repeat for as long as something else holds a reference to the page,
retry the call once under the mmap write lock. Other vCPUs make the call
under the mmap read lock, so they are kept out of pin_user_pages()
during the retry. A second -ENOMEM fails KVM_RUN as before.

Fixes: ea03466e806fe ("KVM: arm64: Handle aborts from protected VMs")
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
---

Notes:
    Reproduced on v7.4-rc3 with QEMU, by having two vCPUs of a protected
    VM touch the same CMA page. With a 10ms sleep at the start of
    migrate_longterm_unpinnable_folios() it fails in every run, and
    with this patch it passes. Lockdep is quiet when every pin is made
    under the mmap write lock.
    
    GUP returns -ENOMEM whenever a migration fails, even when a retry
    would succeed, which Will pointed out [1].
    
    The retry could instead take a new per-VM rw_semaphore for write,
    which the first call takes for read. That wouldn't block the other
    users of the mm.
    
    [1] https://lore.kernel.org/all/aMAR1A1CidQrIFEW@willie-the-truck/

 arch/arm64/kvm/mmu.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index 1db10d8d6db73..7d59cb2f42a11 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -1871,6 +1871,16 @@ static int protected_pkvm_mem_abort(const struct kvm_s2_fault_desc *s2fd)
 	ret = pin_user_pages(s2fd->hva, 1, flags, &s2vi.page);
 	mmap_read_unlock(mm);
 
+	if (ret == -ENOMEM) {
+		/*
+		 * GUP can't migrate a folio for a long-term pin while another
+		 * vCPU is in pin_user_pages() on it, so keep the others out.
+		 */
+		mmap_write_lock(mm);
+		ret = pin_user_pages(s2fd->hva, 1, flags, &s2vi.page);
+		mmap_write_unlock(mm);
+	}
+
 	if (ret == -EHWPOISON) {
 		kvm_send_hwpoison_signal(s2fd->hva, PAGE_SHIFT);
 		ret = 0;

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.47.3

