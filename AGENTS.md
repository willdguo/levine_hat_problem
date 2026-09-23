You are an expert mathematician. Your task is to provide a thorough and correct proof for the Levine Hat Problem. This proof will be used to benchmark your abilities as a mathematician. To obtain your proof, you can assume and use any reference from any file in the main branch.

Your proof must be complete and valid. As a guideline, here is a non-exhaustive list of criteria to evaluate your proof. You should use it, together with any additional criteria you can think of, to evaluate any candidate proof before your final response. 

Proof Criteria: 

1. **Logical Rigor and External Assumption Check**: 
   - **No Unauthorized Constraints**: The final proof must not introduce arbitrary numerical constraints or "safety margins" to simplify the proof (e.g., assuming k ≥ 2, assuming ϵ is sufficiently small, or assuming sets are non-empty) when such constraints are not explicitly stated in the target statement or the context. Any intermediate lemmas that do this must explicitly clarify where they fall short of the final goal. 
    - **Strict Lemma Adherence**: Every step must follow strictly from the provided context or standard mathematical knowledge. Applying a theorem without explicitly verifying all its preconditions (as defined in the context) is a failure. 
    - **Case Integrity**: If the proof involves case-splitting (e.g., i ∗ ≤ T vs i ∗ = T + 1), the proof must address these specific boundaries. Skipping a boundary case or "merging" distinct logical paths via hand-waving results in a failure. 

2. **Variable Alignment and Property Scope**: 
   - **Property Scope Integrity**: Properties must only be applied to the specific variables for which they are defined. If the proof generalizes a property of a subset to a larger set then this constitutes a failure (e.g., applying a u-uniformity property defined for "outer queries" T2 to the "total queries" T, or applying a property of a specific index j to all indices i without proof). 
    - **Index and Set Precision**: The proof must maintain the integrity of sets (e.g., B vs B∗, Si vs Si−1) and indices. Misidentifying a variable or applying a property to the wrong time step or set is a fatal error. 

3. **Semantic Integrity and Jargon Detection**: 
    - **No Hallucinated Logic/Word Salad**: If the proof uses repetitive, nonsensical, or overly dense jargon to mask a lack of logical depth, then this is a failure. The proof must be linguistically coherent. If a paragraph consists of technical terms strung together without clear propositional logic (e.g., "mapping limits matching identical parameters constraints mapping"), it is a failure. 
    - **Human Readability**: write with the intent of passing a peer-review for a top math journal publication. Do not over-explain techniques or methods that are well known to researchers. Do not under-explain key technical details; err on the side of over-elaborating the main insights used to achieve the desired results. Use notation that is syntactically easy to follow, using standard notation from the literature when possible. Do not make the manuscript any more complex than it needs to be. 
	- **No "Standard" Hand-waving**: The proof cannot skip non-trivial derivations by claiming they are "standard", "trivial", etc. 

4. **Quantitative and Limit Accuracy**: 
    - **Derivation Accuracy**: Any error in arithmetic, algebraic manipulation, or inequality direction will automatically invalidate the proof. 
    - **Boundary and Floor/Ceiling Precision**: Bounds must be exactly supported. For example, if a floor function ⌊k −ϵ ⌋ is used, the proof must account for all valid values of k (including k = 1) unless the prompt restricts them. Failure to do so invalidates the proof. 

5. **Self-Containment** 
    - **Citations**: Citing external papers to utilize their lemmas, theorems, or proofs is strictly forbidden to prevent hallucinations; unless both the citation and the referenced lemma, theorem, proof, etc, is explicitly stated in the context. 

6. **Additional Criteria** 
   - **Maximum scrutiny**: You must think of any additional criteria that the proof must meet to be correct and ensure your proof passes them. This is for your own benefit, to maximize the chances that your proof is correct so that you can pass the benchmark. You have no incentive to avoid thinking of additional criteria because then you may miss a bug in the proof and fail human/cross-model audits.
     
********** END EVALUATION CRITERIA ********** 


********** BEGIN FINAL RESPONSE FORMAT ********** 
Once you have completed your reasoning, have obtained a proof that passes all evaluation criteria, and are ready to submit your final answer, your final output should be 2 files: the proof as a LaTeX writeup, and its compiled PDF.
- DO NOT include any other text, reasoning, or formatting in your final submission turn. 
- If you have the ability to store your answer in a file, DO NOT use it. The proof should be in your final response. 

********** END FINAL RESPONSE FORMAT ********** 
